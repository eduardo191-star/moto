.class public Landroid/view/SurfaceView;
.super Landroid/view/View;
.source "SurfaceView.java"

# interfaces
.implements Landroid/view/ViewRootImpl$SurfaceChangedCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/view/SurfaceView$SurfaceViewPositionUpdateListener;,
        Landroid/view/SurfaceView$SyncBufferTransactionCallback;,
        Landroid/view/SurfaceView$SurfaceLifecycleStrategy;
    }
.end annotation


# static fields
.field private static final greylist-max-o DEBUG:Z

.field private static final blacklist DEBUG_POSITION:Z

.field private static final blacklist FORWARD_BACK_KEY_TOLERANCE_MS:J = 0x64L

.field public static final whitelist SURFACE_LIFECYCLE_DEFAULT:I = 0x0

.field public static final whitelist SURFACE_LIFECYCLE_FOLLOWS_ATTACHMENT:I = 0x2

.field public static final whitelist SURFACE_LIFECYCLE_FOLLOWS_VISIBILITY:I = 0x1

.field private static final greylist-max-o TAG:Ljava/lang/String; = "SurfaceView"


# instance fields
.field private blacklist isUseResolutiontuner:Z

.field blacklist mAlpha:F

.field private greylist-max-o mAttachedToWindow:Z

.field blacklist mBackgroundColor:I

.field blacklist mBackgroundControl:Landroid/view/SurfaceControl;

.field private blacklist mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

.field private blacklist mBlastSurfaceControl:Landroid/view/SurfaceControl;

.field final greylist mCallbacks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/SurfaceHolder$Callback;",
            ">;"
        }
    .end annotation
.end field

.field blacklist mClipSurfaceToBounds:Z

.field blacklist mCornerRadius:F

.field private blacklist mDisableBackgroundLayer:Z

.field greylist-max-o mDrawFinished:Z

.field private final greylist mDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field greylist-max-p mDrawingStopped:Z

.field private final blacklist mEmbeddedWindowParams:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Landroid/view/WindowManager$LayoutParams;",
            ">;"
        }
    .end annotation
.end field

.field greylist mFormat:I

.field private final blacklist mFrameCallbackTransaction:Landroid/view/SurfaceControl$Transaction;

.field private greylist-max-o mGlobalListenersAdded:Z

.field greylist mHaveFrame:Z

.field private blacklist mHdrHeadroom:F

.field greylist-max-p mIsCreating:Z

.field greylist-max-p mLastLockTime:J

.field greylist-max-o mLastSurfaceHeight:I

.field greylist-max-o mLastSurfaceWidth:I

.field greylist-max-o mLastWindowVisibility:Z

.field private final blacklist mLimitedHdrEnabled:Z

.field final greylist-max-o mLocation:[I

.field private blacklist mParentSurfaceSequenceId:I

.field private blacklist mPositionListener:Landroid/view/SurfaceView$SurfaceViewPositionUpdateListener;

.field private final greylist-max-o mRTLastReportedPosition:Landroid/graphics/Rect;

.field private final blacklist mRTLastSetCrop:Landroid/graphics/Rect;

.field private blacklist mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

.field greylist mRequestedFormat:I

.field private blacklist mRequestedHdrHeadroom:F

.field greylist-max-p mRequestedHeight:I

.field blacklist mRequestedSubLayer:I

.field private blacklist mRequestedSurfaceLifecycleStrategy:I

.field greylist-max-o mRequestedVisible:Z

.field greylist-max-p mRequestedWidth:I

.field blacklist mRoundedViewportPaint:Landroid/graphics/Paint;

.field private final blacklist mRtDrivenClipping:Z

.field private final greylist-max-o mRtTransaction:Landroid/view/SurfaceControl$Transaction;

.field final greylist-max-o mScreenRect:Landroid/graphics/Rect;

.field private final greylist-max-o mScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

.field greylist-max-o mSubLayer:I

.field final greylist mSurface:Landroid/view/Surface;

.field blacklist mSurfaceControl:Landroid/view/SurfaceControl;

.field final blacklist mSurfaceControlLock:Ljava/lang/Object;

.field private final blacklist mSurfaceControlViewHostParent:Landroid/view/ISurfaceControlViewHostParent;

.field greylist-max-o mSurfaceCreated:Z

.field private blacklist mSurfaceExt:Lcom/mediatek/view/SurfaceExt;

.field private greylist-max-o mSurfaceFlags:I

.field final greylist-max-p mSurfaceFrame:Landroid/graphics/Rect;

.field greylist-max-o mSurfaceHeight:I

.field private final greylist mSurfaceHolder:Landroid/view/SurfaceHolder;

.field private blacklist mSurfaceLifecycleStrategy:I

.field final greylist mSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

.field blacklist mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

.field private final greylist-max-o mSurfaceSession:Landroid/view/SurfaceSession;

.field greylist-max-o mSurfaceWidth:I

.field private final blacklist mSyncGroups:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/window/SurfaceSyncGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mTmpMatrix:Landroid/graphics/Matrix;

.field final greylist-max-o mTmpRect:Landroid/graphics/Rect;

.field blacklist mTransformHint:I

.field greylist-max-o mViewVisibility:Z

.field greylist-max-o mVisible:Z

.field greylist-max-o mWindowSpaceLeft:I

.field greylist-max-o mWindowSpaceTop:I

.field greylist-max-o mWindowStopped:Z

.field greylist-max-o mWindowVisibility:Z


# direct methods
.method public static synthetic blacklist $r8$lambda$NfZyM_TG8F8lqzaOVZ7noREFjzU(Landroid/view/SurfaceView;)Z
    .registers 1

    invoke-direct {p0}, Landroid/view/SurfaceView;->lambda$new$0()Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$YBnSWna8pqXfO6ChPyR7fiW9mv4(Landroid/view/SurfaceView;)V
    .registers 1

    invoke-direct {p0}, Landroid/view/SurfaceView;->performDrawFinished()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$_pMdvlkS5pGjU0467JiRLPVZuqU(Landroid/view/SurfaceView;Landroid/window/SurfaceSyncGroup;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->lambda$handleSyncNoBuffer$2(Landroid/window/SurfaceSyncGroup;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$fEUJ8AN5zlaEQlBS9kCb2vUfWDI(Landroid/view/SurfaceView;Landroid/view/SurfaceView$SyncBufferTransactionCallback;Landroid/window/SurfaceSyncGroup;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/view/SurfaceView;->lambda$handleSyncBufferCallback$1(Landroid/view/SurfaceView$SyncBufferTransactionCallback;Landroid/window/SurfaceSyncGroup;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEmbeddedWindowParams(Landroid/view/SurfaceView;)Ljava/util/concurrent/ConcurrentLinkedQueue;
    .registers 1

    iget-object p0, p0, Landroid/view/SurfaceView;->mEmbeddedWindowParams:Ljava/util/concurrent/ConcurrentLinkedQueue;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRTLastReportedPosition(Landroid/view/SurfaceView;)Landroid/graphics/Rect;
    .registers 1

    iget-object p0, p0, Landroid/view/SurfaceView;->mRTLastReportedPosition:Landroid/graphics/Rect;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRTLastSetCrop(Landroid/view/SurfaceView;)Landroid/graphics/Rect;
    .registers 1

    iget-object p0, p0, Landroid/view/SurfaceView;->mRTLastSetCrop:Landroid/graphics/Rect;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRtTransaction(Landroid/view/SurfaceView;)Landroid/view/SurfaceControl$Transaction;
    .registers 1

    iget-object p0, p0, Landroid/view/SurfaceView;->mRtTransaction:Landroid/view/SurfaceControl$Transaction;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mapplyOrMergeTransaction(Landroid/view/SurfaceView;Landroid/view/SurfaceControl$Transaction;J)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/view/SurfaceView;->applyOrMergeTransaction(Landroid/view/SurfaceControl$Transaction;J)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mrunOnUiThread(Landroid/view/SurfaceView;Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDEBUG()Z
    .registers 1

    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDEBUG_POSITION()Z
    .registers 1

    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG_POSITION:Z

    return v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 170
    const-string v0, "debug.surfaceview.log"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Landroid/view/SurfaceView;->DEBUG:Z

    .line 172
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Landroid/view/SurfaceView;->DEBUG_POSITION:Z

    return-void
.end method

.method public constructor whitelist <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 398
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 399
    return-void
.end method

.method public constructor whitelist <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 402
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 403
    return-void
.end method

.method public constructor whitelist <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .line 406
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 407
    return-void
.end method

.method public constructor whitelist <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I
    .param p4, "defStyleRes"    # I

    .line 410
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IIZ)V

    .line 411
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/util/AttributeSet;IIZ)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I
    .param p4, "defStyleRes"    # I
    .param p5, "disableBackgroundLayer"    # Z

    .line 416
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 177
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mCallbacks:Ljava/util/ArrayList;

    .line 182
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Landroid/view/SurfaceView;->mLocation:[I

    .line 189
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>(Z)V

    iput-object v0, p0, Landroid/view/SurfaceView;->mSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 194
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0}, Landroid/view/Surface;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    .line 198
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mDrawingStopped:Z

    .line 204
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/view/SurfaceView;->mDrawFinished:Z

    .line 206
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 207
    new-instance v2, Landroid/view/SurfaceSession;

    invoke-direct {v2}, Landroid/view/SurfaceSession;-><init>()V

    iput-object v2, p0, Landroid/view/SurfaceView;->mSurfaceSession:Landroid/view/SurfaceSession;

    .line 208
    invoke-static {}, Lcom/android/graphics/hwui/flags/Flags;->limitedHdr()Z

    move-result v2

    iput-boolean v2, p0, Landroid/view/SurfaceView;->mLimitedHdrEnabled:Z

    .line 212
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mDisableBackgroundLayer:Z

    .line 214
    iput v0, p0, Landroid/view/SurfaceView;->mRequestedSurfaceLifecycleStrategy:I

    .line 216
    iput v0, p0, Landroid/view/SurfaceView;->mSurfaceLifecycleStrategy:I

    .line 219
    const/4 v2, 0x0

    iput v2, p0, Landroid/view/SurfaceView;->mRequestedHdrHeadroom:F

    .line 220
    iput v2, p0, Landroid/view/SurfaceView;->mHdrHeadroom:F

    .line 226
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControlLock:Ljava/lang/Object;

    .line 227
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    .line 231
    const/4 v2, -0x2

    iput v2, p0, Landroid/view/SurfaceView;->mSubLayer:I

    .line 232
    iput v2, p0, Landroid/view/SurfaceView;->mRequestedSubLayer:I

    .line 234
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mIsCreating:Z

    .line 238
    new-instance v2, Landroid/view/SurfaceView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Landroid/view/SurfaceView$$ExternalSyntheticLambda0;-><init>(Landroid/view/SurfaceView;)V

    iput-object v2, p0, Landroid/view/SurfaceView;->mScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    .line 241
    invoke-static {}, Lcom/mediatek/view/SurfaceFactory;->getInstance()Lcom/mediatek/view/SurfaceFactory;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/view/SurfaceFactory;->getSurfaceExt()Lcom/mediatek/view/SurfaceExt;

    move-result-object v2

    iput-object v2, p0, Landroid/view/SurfaceView;->mSurfaceExt:Lcom/mediatek/view/SurfaceExt;

    .line 242
    iput-boolean v0, p0, Landroid/view/SurfaceView;->isUseResolutiontuner:Z

    .line 245
    new-instance v2, Landroid/view/SurfaceView$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Landroid/view/SurfaceView$$ExternalSyntheticLambda1;-><init>(Landroid/view/SurfaceView;)V

    iput-object v2, p0, Landroid/view/SurfaceView;->mDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 255
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    .line 256
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mWindowVisibility:Z

    .line 257
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mLastWindowVisibility:Z

    .line 258
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mViewVisibility:Z

    .line 259
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    .line 261
    const/4 v2, -0x1

    iput v2, p0, Landroid/view/SurfaceView;->mRequestedWidth:I

    .line 264
    iput v2, p0, Landroid/view/SurfaceView;->mRequestedHeight:I

    .line 270
    const/4 v3, 0x4

    iput v3, p0, Landroid/view/SurfaceView;->mRequestedFormat:I

    .line 275
    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, p0, Landroid/view/SurfaceView;->mAlpha:F

    .line 277
    const/high16 v4, -0x1000000

    iput v4, p0, Landroid/view/SurfaceView;->mBackgroundColor:I

    .line 279
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mHaveFrame:Z

    .line 284
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    .line 285
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Landroid/view/SurfaceView;->mLastLockTime:J

    .line 289
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mVisible:Z

    .line 290
    iput v2, p0, Landroid/view/SurfaceView;->mWindowSpaceLeft:I

    .line 291
    iput v2, p0, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    .line 292
    iput v2, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    .line 293
    iput v2, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    .line 295
    iput v2, p0, Landroid/view/SurfaceView;->mFormat:I

    .line 300
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    iput-object v4, p0, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    .line 303
    iput v2, p0, Landroid/view/SurfaceView;->mLastSurfaceWidth:I

    iput v2, p0, Landroid/view/SurfaceView;->mLastSurfaceHeight:I

    .line 304
    iput v0, p0, Landroid/view/SurfaceView;->mTransformHint:I

    .line 309
    iput v3, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    .line 311
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mSyncGroups:Landroid/util/ArraySet;

    .line 317
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mRtTransaction:Landroid/view/SurfaceControl$Transaction;

    .line 324
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mFrameCallbackTransaction:Landroid/view/SurfaceControl$Transaction;

    .line 329
    new-instance v0, Landroid/view/RemoteAccessibilityController;

    invoke-direct {v0, p0}, Landroid/view/RemoteAccessibilityController;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

    .line 332
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    .line 340
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mEmbeddedWindowParams:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 343
    new-instance v0, Landroid/view/SurfaceView$1;

    invoke-direct {v0, p0}, Landroid/view/SurfaceView$1;-><init>(Landroid/view/SurfaceView;)V

    iput-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControlViewHostParent:Landroid/view/ISurfaceControlViewHostParent;

    .line 395
    invoke-static {}, Lcom/android/graphics/hwui/flags/Flags;->clipSurfaceviews()Z

    move-result v0

    iput-boolean v0, p0, Landroid/view/SurfaceView;->mRtDrivenClipping:Z

    .line 1602
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mRTLastReportedPosition:Landroid/graphics/Rect;

    .line 1603
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mRTLastSetCrop:Landroid/graphics/Rect;

    .line 1723
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/view/SurfaceView;->mPositionListener:Landroid/view/SurfaceView$SurfaceViewPositionUpdateListener;

    .line 1788
    new-instance v0, Landroid/view/SurfaceView$2;

    invoke-direct {v0, p0}, Landroid/view/SurfaceView$2;-><init>(Landroid/view/SurfaceView;)V

    iput-object v0, p0, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    .line 417
    invoke-virtual {p0, v1}, Landroid/view/SurfaceView;->setWillNotDraw(Z)V

    .line 418
    iput-boolean p5, p0, Landroid/view/SurfaceView;->mDisableBackgroundLayer:Z

    .line 420
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceExt:Lcom/mediatek/view/SurfaceExt;

    invoke-virtual {v0}, Lcom/mediatek/view/SurfaceExt;->initResolutionTunner()V

    .line 422
    return-void
.end method

.method private blacklist applyOrMergeTransaction(Landroid/view/SurfaceControl$Transaction;J)V
    .registers 5
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "frameNumber"    # J

    .line 1593
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 1594
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    if-eqz v0, :cond_a

    .line 1596
    invoke-virtual {v0, p1, p2, p3}, Landroid/view/ViewRootImpl;->mergeWithNextTransaction(Landroid/view/SurfaceControl$Transaction;J)V

    goto :goto_d

    .line 1598
    :cond_a
    invoke-virtual {p1}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 1600
    :goto_d
    return-void
.end method

.method private blacklist applyTransactionOnVriDraw(Landroid/view/SurfaceControl$Transaction;)V
    .registers 3
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 2220
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 2221
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    if-eqz v0, :cond_a

    .line 2223
    invoke-virtual {v0, p1}, Landroid/view/ViewRootImpl;->applyTransactionOnDraw(Landroid/view/SurfaceControl$Transaction;)Z

    goto :goto_d

    .line 2225
    :cond_a
    invoke-virtual {p1}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 2227
    :goto_d
    return-void
.end method

.method private blacklist clearSurfaceViewPort(Landroid/graphics/Canvas;)V
    .registers 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 689
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getAlpha()F

    move-result v8

    .line 690
    .local v8, "alpha":F
    iget v0, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3d

    .line 691
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    .line 692
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mClipSurfaceToBounds:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_1f

    .line 693
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget-object v1, p0, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    .line 695
    :cond_1f
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v0

    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v0

    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v3, v0

    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v0

    iget v5, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    iget v6, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    move-object v0, p1

    move v7, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->punchHole(FFFFFFF)V

    goto :goto_50

    .line 705
    :cond_3d
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v0

    int-to-float v3, v0

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v0

    int-to-float v4, v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    move v7, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->punchHole(FFFFFFF)V

    .line 707
    :goto_50
    return-void
.end method

.method private blacklist copySurface(ZZ)V
    .registers 5
    .param p1, "surfaceControlCreated"    # Z
    .param p2, "bufferSizeChanged"    # Z

    .line 1435
    if-eqz p1, :cond_9

    .line 1436
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    invoke-virtual {v0, v1}, Landroid/view/Surface;->copyFrom(Landroid/graphics/BLASTBufferQueue;)V

    .line 1439
    :cond_9
    if-eqz p2, :cond_28

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_28

    .line 1446
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    if-eqz v0, :cond_28

    .line 1447
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    invoke-virtual {v1}, Landroid/graphics/BLASTBufferQueue;->createSurfaceWithHandle()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/Surface;->transferFrom(Landroid/view/Surface;)V

    .line 1450
    :cond_28
    return-void
.end method

.method private blacklist createBlastSurfaceControls(Landroid/view/ViewRootImpl;Ljava/lang/String;Landroid/view/SurfaceControl$Transaction;)V
    .registers 10
    .param p1, "viewRoot"    # Landroid/view/ViewRootImpl;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "surfaceUpdateTransaction"    # Landroid/view/SurfaceControl$Transaction;

    .line 1486
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    const-string v1, "SurfaceView.updateSurface"

    if-nez v0, :cond_2b

    .line 1487
    new-instance v0, Landroid/view/SurfaceControl$Builder;

    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceSession:Landroid/view/SurfaceSession;

    invoke-direct {v0, v2}, Landroid/view/SurfaceControl$Builder;-><init>(Landroid/view/SurfaceSession;)V

    .line 1488
    invoke-virtual {v0, p2}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1489
    invoke-virtual {v0, p0}, Landroid/view/SurfaceControl$Builder;->setLocalOwnerView(Landroid/view/View;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1490
    invoke-virtual {p1, p3}, Landroid/view/ViewRootImpl;->updateAndGetBoundsLayer(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/SurfaceControl$Builder;->setParent(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1491
    invoke-virtual {v0, v1}, Landroid/view/SurfaceControl$Builder;->setCallsite(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1492
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->setContainerLayer()Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1493
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object v0

    iput-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 1496
    :cond_2b
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_72

    .line 1497
    new-instance v0, Landroid/view/SurfaceControl$Builder;

    iget-object v4, p0, Landroid/view/SurfaceView;->mSurfaceSession:Landroid/view/SurfaceSession;

    invoke-direct {v0, v4}, Landroid/view/SurfaceControl$Builder;-><init>(Landroid/view/SurfaceSession;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "(BLAST)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1498
    invoke-virtual {v0, v4}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1499
    invoke-virtual {v0, p0}, Landroid/view/SurfaceControl$Builder;->setLocalOwnerView(Landroid/view/View;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    iget-object v4, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 1500
    invoke-virtual {v0, v4}, Landroid/view/SurfaceControl$Builder;->setParent(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    iget v4, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    .line 1501
    invoke-virtual {v0, v4}, Landroid/view/SurfaceControl$Builder;->setFlags(I)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1502
    invoke-virtual {v0, v3}, Landroid/view/SurfaceControl$Builder;->setHidden(Z)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1503
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->setBLASTLayer()Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1504
    invoke-virtual {v0, v1}, Landroid/view/SurfaceControl$Builder;->setCallsite(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1505
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object v0

    iput-object v0, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    goto :goto_95

    .line 1508
    :cond_72
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    iget v4, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    and-int/lit16 v4, v4, 0x400

    if-eqz v4, :cond_7c

    move v4, v2

    goto :goto_7d

    :cond_7c
    move v4, v3

    .line 1509
    :goto_7d
    invoke-virtual {p3, v0, v4}, Landroid/view/SurfaceControl$Transaction;->setOpaque(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    iget-object v4, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    iget v5, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    and-int/lit16 v5, v5, 0x80

    if-eqz v5, :cond_8b

    move v5, v2

    goto :goto_8c

    :cond_8b
    move v5, v3

    .line 1510
    :goto_8c
    invoke-virtual {v0, v4, v5}, Landroid/view/SurfaceControl$Transaction;->setSecure(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    iget-object v4, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    .line 1511
    invoke-virtual {v0, v4}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 1514
    :goto_95
    iget-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    if-nez v0, :cond_d3

    .line 1515
    new-instance v0, Landroid/view/SurfaceControl$Builder;

    iget-object v4, p0, Landroid/view/SurfaceView;->mSurfaceSession:Landroid/view/SurfaceSession;

    invoke-direct {v0, v4}, Landroid/view/SurfaceControl$Builder;-><init>(Landroid/view/SurfaceSession;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Background for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1516
    invoke-virtual {v0, v4}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1517
    invoke-virtual {v0, p0}, Landroid/view/SurfaceControl$Builder;->setLocalOwnerView(Landroid/view/View;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1518
    invoke-virtual {v0, v2}, Landroid/view/SurfaceControl$Builder;->setOpaque(Z)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1519
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->setColorLayer()Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 1520
    invoke-virtual {v0, v2}, Landroid/view/SurfaceControl$Builder;->setParent(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1521
    invoke-virtual {v0, v1}, Landroid/view/SurfaceControl$Builder;->setCallsite(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1522
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object v0

    iput-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    .line 1527
    :cond_d3
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    if-eqz v0, :cond_dc

    .line 1528
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    invoke-virtual {v0}, Landroid/graphics/BLASTBufferQueue;->destroy()V

    .line 1530
    :cond_dc
    invoke-virtual {p1}, Landroid/view/ViewRootImpl;->getBufferTransformHint()I

    move-result v0

    iput v0, p0, Landroid/view/SurfaceView;->mTransformHint:I

    .line 1531
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    iget v1, p0, Landroid/view/SurfaceView;->mTransformHint:I

    invoke-virtual {v0, v1}, Landroid/view/SurfaceControl;->setTransformHint(I)V

    .line 1533
    new-instance v0, Landroid/graphics/BLASTBufferQueue;

    invoke-direct {v0, p2, v3}, Landroid/graphics/BLASTBufferQueue;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    .line 1534
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iget v3, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    iget v4, p0, Landroid/view/SurfaceView;->mFormat:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/BLASTBufferQueue;->update(Landroid/view/SurfaceControl;III)V

    .line 1535
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    sget-object v1, Landroid/view/ViewRootImpl;->sTransactionHangCallback:Landroid/graphics/BLASTBufferQueue$TransactionHangCallback;

    invoke-virtual {v0, v1}, Landroid/graphics/BLASTBufferQueue;->setTransactionHangCallback(Landroid/graphics/BLASTBufferQueue$TransactionHangCallback;)V

    .line 1536
    return-void
.end method

.method private greylist-max-o getSurfaceCallbacks()[Landroid/view/SurfaceHolder$Callback;
    .registers 4

    .line 1727
    iget-object v0, p0, Landroid/view/SurfaceView;->mCallbacks:Ljava/util/ArrayList;

    monitor-enter v0

    .line 1728
    :try_start_3
    iget-object v1, p0, Landroid/view/SurfaceView;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Landroid/view/SurfaceHolder$Callback;

    .line 1729
    .local v1, "callbacks":[Landroid/view/SurfaceHolder$Callback;
    iget-object v2, p0, Landroid/view/SurfaceView;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 1730
    monitor-exit v0

    .line 1731
    return-object v1

    .line 1730
    .end local v1    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method private blacklist handleSyncBufferCallback([Landroid/view/SurfaceHolder$Callback;Landroid/view/SurfaceView$SyncBufferTransactionCallback;)V
    .registers 5
    .param p1, "callbacks"    # [Landroid/view/SurfaceHolder$Callback;
    .param p2, "syncBufferTransactionCallback"    # Landroid/view/SurfaceView$SyncBufferTransactionCallback;

    .line 1355
    new-instance v0, Landroid/window/SurfaceSyncGroup;

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/window/SurfaceSyncGroup;-><init>(Ljava/lang/String;)V

    .line 1356
    .local v0, "surfaceSyncGroup":Landroid/window/SurfaceSyncGroup;
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewRootImpl;->addToSync(Landroid/window/SurfaceSyncGroup;)V

    .line 1357
    new-instance v1, Landroid/view/SurfaceView$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2, v0}, Landroid/view/SurfaceView$$ExternalSyntheticLambda5;-><init>(Landroid/view/SurfaceView;Landroid/view/SurfaceView$SyncBufferTransactionCallback;Landroid/window/SurfaceSyncGroup;)V

    invoke-direct {p0, p1, v1}, Landroid/view/SurfaceView;->redrawNeededAsync([Landroid/view/SurfaceHolder$Callback;Ljava/lang/Runnable;)V

    .line 1368
    return-void
.end method

.method private blacklist handleSyncNoBuffer([Landroid/view/SurfaceHolder$Callback;)V
    .registers 5
    .param p1, "callbacks"    # [Landroid/view/SurfaceHolder$Callback;

    .line 1371
    new-instance v0, Landroid/window/SurfaceSyncGroup;

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/window/SurfaceSyncGroup;-><init>(Ljava/lang/String;)V

    .line 1372
    .local v0, "surfaceSyncGroup":Landroid/window/SurfaceSyncGroup;
    iget-object v1, p0, Landroid/view/SurfaceView;->mSyncGroups:Landroid/util/ArraySet;

    monitor-enter v1

    .line 1373
    :try_start_c
    iget-object v2, p0, Landroid/view/SurfaceView;->mSyncGroups:Landroid/util/ArraySet;

    invoke-virtual {v2, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1374
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_1b

    .line 1376
    new-instance v1, Landroid/view/SurfaceView$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0}, Landroid/view/SurfaceView$$ExternalSyntheticLambda2;-><init>(Landroid/view/SurfaceView;Landroid/window/SurfaceSyncGroup;)V

    invoke-direct {p0, p1, v1}, Landroid/view/SurfaceView;->redrawNeededAsync([Landroid/view/SurfaceHolder$Callback;Ljava/lang/Runnable;)V

    .line 1384
    return-void

    .line 1374
    :catchall_1b
    move-exception v2

    :try_start_1c
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw v2
.end method

.method private blacklist initEmbeddedHierarchyForAccessibility(Landroid/view/SurfaceControlViewHost$SurfacePackage;)V
    .registers 6
    .param p1, "p"    # Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 2141
    invoke-virtual {p1}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->getAccessibilityEmbeddedConnection()Landroid/view/accessibility/IAccessibilityEmbeddedConnection;

    move-result-object v0

    .line 2142
    .local v0, "connection":Landroid/view/accessibility/IAccessibilityEmbeddedConnection;
    iget-object v1, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

    invoke-virtual {v1, v0}, Landroid/view/RemoteAccessibilityController;->alreadyAssociated(Landroid/view/accessibility/IAccessibilityEmbeddedConnection;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 2143
    return-void

    .line 2145
    :cond_d
    iget-object v1, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

    .line 2146
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v2

    iget-object v2, v2, Landroid/view/ViewRootImpl;->mLeashToken:Landroid/os/IBinder;

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getAccessibilityViewId()I

    move-result v3

    .line 2145
    invoke-virtual {v1, v0, v2, v3}, Landroid/view/RemoteAccessibilityController;->assosciateHierarchy(Landroid/view/accessibility/IAccessibilityEmbeddedConnection;Landroid/os/IBinder;I)V

    .line 2148
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/view/SurfaceView;->updateEmbeddedAccessibilityMatrix(Z)V

    .line 2149
    return-void
.end method

.method private greylist-max-o isAboveParent()Z
    .registers 2

    .line 1758
    iget v0, p0, Landroid/view/SurfaceView;->mSubLayer:I

    if-ltz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private synthetic blacklist lambda$handleSyncBufferCallback$1(Landroid/view/SurfaceView$SyncBufferTransactionCallback;Landroid/window/SurfaceSyncGroup;)V
    .registers 5
    .param p1, "syncBufferTransactionCallback"    # Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .param p2, "surfaceSyncGroup"    # Landroid/window/SurfaceSyncGroup;

    .line 1358
    const/4 v0, 0x0

    .line 1359
    .local v0, "t":Landroid/view/SurfaceControl$Transaction;
    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    if-eqz v1, :cond_e

    .line 1360
    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    invoke-virtual {v1}, Landroid/graphics/BLASTBufferQueue;->stopContinuousSyncTransaction()V

    .line 1361
    invoke-virtual {p1}, Landroid/view/SurfaceView$SyncBufferTransactionCallback;->waitForTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    .line 1364
    :cond_e
    invoke-virtual {p2, v0}, Landroid/window/SurfaceSyncGroup;->addTransaction(Landroid/view/SurfaceControl$Transaction;)V

    .line 1365
    invoke-virtual {p2}, Landroid/window/SurfaceSyncGroup;->markSyncReady()V

    .line 1366
    invoke-direct {p0}, Landroid/view/SurfaceView;->onDrawFinished()V

    .line 1367
    return-void
.end method

.method private synthetic blacklist lambda$handleSyncNoBuffer$2(Landroid/window/SurfaceSyncGroup;)V
    .registers 4
    .param p1, "surfaceSyncGroup"    # Landroid/window/SurfaceSyncGroup;

    .line 1377
    iget-object v0, p0, Landroid/view/SurfaceView;->mSyncGroups:Landroid/util/ArraySet;

    monitor-enter v0

    .line 1378
    :try_start_3
    iget-object v1, p0, Landroid/view/SurfaceView;->mSyncGroups:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 1379
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_10

    .line 1380
    invoke-virtual {p1}, Landroid/window/SurfaceSyncGroup;->markSyncReady()V

    .line 1381
    invoke-direct {p0}, Landroid/view/SurfaceView;->onDrawFinished()V

    .line 1382
    return-void

    .line 1379
    :catchall_10
    move-exception v1

    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw v1
.end method

.method private synthetic blacklist lambda$new$0()Z
    .registers 3

    .line 250
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_f

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v0

    if-lez v0, :cond_f

    move v0, v1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mHaveFrame:Z

    .line 251
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 252
    return v1
.end method

.method private blacklist notifySurfaceDestroyed()V
    .registers 7

    .line 2152
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-eqz v0, :cond_53

    .line 2153
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z

    if-eqz v0, :cond_28

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " surfaceDestroyed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SurfaceView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2155
    :cond_28
    invoke-direct {p0}, Landroid/view/SurfaceView;->getSurfaceCallbacks()[Landroid/view/SurfaceHolder$Callback;

    move-result-object v0

    .line 2156
    .local v0, "callbacks":[Landroid/view/SurfaceHolder$Callback;
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_2f
    if-ge v3, v1, :cond_3b

    aget-object v4, v0, v3

    .line 2157
    .local v4, "c":Landroid/view/SurfaceHolder$Callback;
    iget-object v5, p0, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v4, v5}, Landroid/view/SurfaceHolder$Callback;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    .line 2156
    .end local v4    # "c":Landroid/view/SurfaceHolder$Callback;
    add-int/lit8 v3, v3, 0x1

    goto :goto_2f

    .line 2160
    :cond_3b
    iget-boolean v1, p0, Landroid/view/SurfaceView;->isUseResolutiontuner:Z

    if-eqz v1, :cond_46

    .line 2161
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewRootImpl;->setSurfaceViewCreated(Z)V

    .line 2175
    :cond_46
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-eqz v1, :cond_53

    .line 2176
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->forceScopedDisconnect()V

    .line 2179
    .end local v0    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    :cond_53
    return-void
.end method

.method private greylist-max-o onDrawFinished()V
    .registers 3

    .line 1539
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z

    if-eqz v0, :cond_20

    .line 1540
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " finishedDrawing"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SurfaceView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1544
    :cond_20
    new-instance v0, Landroid/view/SurfaceView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Landroid/view/SurfaceView$$ExternalSyntheticLambda3;-><init>(Landroid/view/SurfaceView;)V

    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1545
    return-void
.end method

.method private greylist-max-o performDrawFinished()V
    .registers 2

    .line 529
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/SurfaceView;->mDrawFinished:Z

    .line 530
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    if-eqz v0, :cond_f

    .line 531
    iget-object v0, p0, Landroid/view/SurfaceView;->mParent:Landroid/view/ViewParent;

    invoke-interface {v0, p0}, Landroid/view/ViewParent;->requestTransparentRegion(Landroid/view/View;)V

    .line 532
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 534
    :cond_f
    return-void
.end method

.method private blacklist performSurfaceTransaction(Landroid/view/ViewRootImpl;Landroid/content/res/CompatibilityInfo$Translator;ZZZZZLandroid/view/SurfaceControl$Transaction;)Z
    .registers 32
    .param p1, "viewRoot"    # Landroid/view/ViewRootImpl;
    .param p2, "translator"    # Landroid/content/res/CompatibilityInfo$Translator;
    .param p3, "creating"    # Z
    .param p4, "sizeChanged"    # Z
    .param p5, "hintChanged"    # Z
    .param p6, "relativeZChanged"    # Z
    .param p7, "hdrHeadroomChanged"    # Z
    .param p8, "surfaceUpdateTransaction"    # Landroid/view/SurfaceControl$Transaction;

    .line 988
    move-object/from16 v8, p0

    move-object/from16 v9, p2

    move-object/from16 v10, p8

    const/4 v11, 0x0

    .line 990
    .local v11, "realSizeChanged":Z
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 992
    :try_start_c
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->surfaceShouldExist()Z

    move-result v0

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-nez v0, :cond_16

    move v0, v12

    goto :goto_17

    :cond_16
    move v0, v13

    :goto_17
    iput-boolean v0, v8, Landroid/view/SurfaceView;->mDrawingStopped:Z

    .line 994
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z
    :try_end_1b
    .catchall {:try_start_c .. :try_end_1b} :catchall_1c0

    const-string v14, "SurfaceView"

    if-eqz v0, :cond_3f

    :try_start_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Cur surface: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v8, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1002
    :cond_3f
    if-eqz p3, :cond_4d

    .line 1003
    invoke-direct {v8, v10}, Landroid/view/SurfaceView;->updateRelativeZ(Landroid/view/SurfaceControl$Transaction;)V

    .line 1004
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    if-eqz v0, :cond_4d

    .line 1005
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    invoke-direct {v8, v10, v0}, Landroid/view/SurfaceView;->reparentSurfacePackage(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControlViewHost$SurfacePackage;)V

    .line 1008
    :cond_4d
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewRootImpl;->getSurfaceSequenceId()I

    move-result v0

    iput v0, v8, Landroid/view/SurfaceView;->mParentSurfaceSequenceId:I

    .line 1012
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_68

    .line 1013
    iget-boolean v0, v8, Landroid/view/SurfaceView;->mViewVisibility:Z

    if-eqz v0, :cond_63

    .line 1014
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v10, v0}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    goto :goto_68

    .line 1016
    :cond_63
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v10, v0}, Landroid/view/SurfaceControl$Transaction;->hide(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 1020
    :cond_68
    :goto_68
    invoke-direct {v8, v10}, Landroid/view/SurfaceView;->updateBackgroundVisibility(Landroid/view/SurfaceControl$Transaction;)V

    .line 1021
    invoke-direct {v8, v10}, Landroid/view/SurfaceView;->updateBackgroundColor(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    .line 1022
    iget-boolean v0, v8, Landroid/view/SurfaceView;->mLimitedHdrEnabled:Z

    if-eqz v0, :cond_7d

    if-nez p7, :cond_76

    if-eqz p3, :cond_7d

    .line 1023
    :cond_76
    iget-object v0, v8, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    iget v1, v8, Landroid/view/SurfaceView;->mHdrHeadroom:F

    invoke-virtual {v10, v0, v1}, Landroid/view/SurfaceControl$Transaction;->setDesiredHdrHeadroom(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 1026
    :cond_7d
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->isAboveParent()Z

    move-result v0

    if-eqz v0, :cond_8c

    .line 1027
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getAlpha()F

    move-result v0

    .line 1028
    .local v0, "alpha":F
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v10, v1, v0}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 1031
    .end local v0    # "alpha":F
    :cond_8c
    if-eqz p6, :cond_9e

    .line 1032
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->isAboveParent()Z

    move-result v0

    if-nez v0, :cond_9b

    .line 1035
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v10, v0, v1}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 1037
    :cond_9b
    invoke-direct {v8, v10}, Landroid/view/SurfaceView;->updateRelativeZ(Landroid/view/SurfaceControl$Transaction;)V

    .line 1040
    :cond_9e
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget v1, v8, Landroid/view/SurfaceView;->mCornerRadius:F

    invoke-virtual {v10, v0, v1}, Landroid/view/SurfaceControl$Transaction;->setCornerRadius(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 1041
    if-nez p4, :cond_a9

    if-eqz p5, :cond_ae

    :cond_a9
    if-nez p3, :cond_ae

    .line 1042
    invoke-direct {v8, v10}, Landroid/view/SurfaceView;->setBufferSize(Landroid/view/SurfaceControl$Transaction;)V

    .line 1044
    :cond_ae
    if-nez p4, :cond_b8

    if-nez p3, :cond_b8

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_16d

    .line 1046
    :cond_b8
    iget-boolean v0, v8, Landroid/view/SurfaceView;->mRtDrivenClipping:Z

    if-eqz v0, :cond_c2

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_db

    .line 1051
    :cond_c2
    iget-boolean v0, v8, Landroid/view/SurfaceView;->mClipSurfaceToBounds:Z

    if-eqz v0, :cond_d2

    iget-object v0, v8, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_d2

    .line 1052
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget-object v1, v8, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    invoke-virtual {v10, v0, v1}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;Landroid/graphics/Rect;)Landroid/view/SurfaceControl$Transaction;

    goto :goto_db

    .line 1054
    :cond_d2
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iget v2, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    invoke-virtual {v10, v0, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;

    .line 1059
    :cond_db
    :goto_db
    iget-object v0, v8, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iget v2, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    invoke-virtual {v10, v0, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setDesintationFrame(Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;

    .line 1062
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_f2

    .line 1065
    iget v0, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    invoke-direct {v8, v0, v1}, Landroid/view/SurfaceView;->replacePositionUpdateListener(II)V

    goto :goto_11b

    .line 1067
    :cond_f2
    iget-object v3, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget-object v0, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    iget-object v0, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v5, v0, Landroid/graphics/Rect;->top:I

    iget-object v0, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 1070
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    int-to-float v1, v1

    div-float v6, v0, v1

    iget-object v0, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 1071
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    int-to-float v1, v1

    div-float v7, v0, v1

    .line 1067
    move-object/from16 v1, p0

    move-object/from16 v2, p8

    invoke-virtual/range {v1 .. v7}, Landroid/view/SurfaceView;->onSetSurfacePositionAndScale(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;IIFF)V

    .line 1073
    :goto_11b
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG_POSITION:Z

    if-eqz v0, :cond_16d

    .line 1074
    const-string v0, "%d performSurfaceTransaction %s position = [%d, %d, %d, %d] surfaceSize = %dx%d"

    .line 1077
    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 1078
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->isHardwareAccelerated()Z

    move-result v1

    if-eqz v1, :cond_132

    const-string v1, "RenderWorker"

    goto :goto_134

    :cond_132
    const-string v1, "UI Thread"

    :goto_134
    move-object/from16 v16, v1

    iget-object v1, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    .line 1079
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    iget-object v1, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    iget-object v1, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    iget-object v1, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    .line 1080
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    filled-new-array/range {v15 .. v22}, [Ljava/lang/Object;

    move-result-object v1

    .line 1074
    invoke-static {v0, v1}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1083
    :cond_16d
    invoke-direct {v8, v10}, Landroid/view/SurfaceView;->applyTransactionOnVriDraw(Landroid/view/SurfaceControl$Transaction;)V

    .line 1084
    invoke-virtual {v8, v13}, Landroid/view/SurfaceView;->updateEmbeddedAccessibilityMatrix(Z)V

    .line 1086
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iput v13, v0, Landroid/graphics/Rect;->left:I

    .line 1087
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iput v13, v0, Landroid/graphics/Rect;->top:I

    .line 1088
    if-nez v9, :cond_18a

    .line 1089
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 1090
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    goto :goto_1a2

    .line 1092
    :cond_18a
    iget v0, v9, Landroid/content/res/CompatibilityInfo$Translator;->applicationInvertedScale:F

    .line 1093
    .local v0, "appInvertedScale":F
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v2, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 1094
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v2, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    .line 1096
    .end local v0    # "appInvertedScale":F
    :goto_1a2
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    .line 1097
    .local v0, "surfaceWidth":I
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    .line 1098
    .local v1, "surfaceHeight":I
    iget v2, v8, Landroid/view/SurfaceView;->mLastSurfaceWidth:I

    if-ne v2, v0, :cond_1b4

    iget v2, v8, Landroid/view/SurfaceView;->mLastSurfaceHeight:I

    if-eq v2, v1, :cond_1b3

    goto :goto_1b4

    :cond_1b3
    move v12, v13

    :cond_1b4
    :goto_1b4
    move v11, v12

    .line 1100
    iput v0, v8, Landroid/view/SurfaceView;->mLastSurfaceWidth:I

    .line 1101
    iput v1, v8, Landroid/view/SurfaceView;->mLastSurfaceHeight:I
    :try_end_1b9
    .catchall {:try_start_1f .. :try_end_1b9} :catchall_1c0

    .line 1103
    .end local v0    # "surfaceWidth":I
    .end local v1    # "surfaceHeight":I
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1104
    nop

    .line 1106
    return v11

    .line 1103
    :catchall_1c0
    move-exception v0

    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1104
    throw v0
.end method

.method private blacklist redrawNeededAsync([Landroid/view/SurfaceHolder$Callback;Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "callbacks"    # [Landroid/view/SurfaceHolder$Callback;
    .param p2, "callbacksCollected"    # Ljava/lang/Runnable;

    .line 1388
    new-instance v0, Lcom/android/internal/view/SurfaceCallbackHelper;

    invoke-direct {v0, p2}, Lcom/android/internal/view/SurfaceCallbackHelper;-><init>(Ljava/lang/Runnable;)V

    .line 1389
    .local v0, "sch":Lcom/android/internal/view/SurfaceCallbackHelper;
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/view/SurfaceCallbackHelper;->dispatchSurfaceRedrawNeededAsync(Landroid/view/SurfaceHolder;[Landroid/view/SurfaceHolder$Callback;)V

    .line 1390
    return-void
.end method

.method private blacklist releaseSurfaces(Z)V
    .registers 8
    .param p1, "releaseSurfacePackage"    # Z

    .line 930
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Landroid/view/SurfaceView;->mAlpha:F

    .line 931
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->destroy()V

    .line 932
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControlLock:Ljava/lang/Object;

    monitor-enter v0

    .line 933
    :try_start_c
    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    const/4 v2, 0x0

    if-eqz v1, :cond_18

    .line 934
    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    invoke-virtual {v1}, Landroid/graphics/BLASTBufferQueue;->destroy()V

    .line 935
    iput-object v2, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    .line 938
    :cond_18
    new-instance v1, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v1}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 939
    .local v1, "transaction":Landroid/view/SurfaceControl$Transaction;
    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v3, :cond_28

    .line 940
    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v3}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 941
    iput-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 943
    :cond_28
    iget-object v3, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    if-eqz v3, :cond_33

    .line 944
    iget-object v3, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v3}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 945
    iput-object v2, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    .line 947
    :cond_33
    iget-object v3, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v3, :cond_3e

    .line 948
    iget-object v3, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v3}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 949
    iput-object v2, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    .line 952
    :cond_3e
    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;
    :try_end_40
    .catchall {:try_start_c .. :try_end_40} :catchall_67

    if-eqz v3, :cond_62

    .line 954
    :try_start_42
    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    invoke-virtual {v3}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->getRemoteInterface()Landroid/view/ISurfaceControlViewHost;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/view/ISurfaceControlViewHost;->attachParentInterface(Landroid/view/ISurfaceControlViewHostParent;)V

    .line 955
    iget-object v3, p0, Landroid/view/SurfaceView;->mEmbeddedWindowParams:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V
    :try_end_50
    .catch Landroid/os/RemoteException; {:try_start_42 .. :try_end_50} :catch_51
    .catchall {:try_start_42 .. :try_end_50} :catchall_67

    .line 959
    goto :goto_59

    .line 956
    :catch_51
    move-exception v3

    .line 957
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_52
    const-string v4, "SurfaceView"

    const-string v5, "Failed to remove parent interface from SCVH. Likely SCVH is already dead"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 960
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_59
    if-eqz p1, :cond_62

    .line 961
    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    invoke-virtual {v3}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->release()V

    .line 962
    iput-object v2, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 966
    :cond_62
    invoke-direct {p0, v1}, Landroid/view/SurfaceView;->applyTransactionOnVriDraw(Landroid/view/SurfaceControl$Transaction;)V

    .line 967
    .end local v1    # "transaction":Landroid/view/SurfaceControl$Transaction;
    monitor-exit v0

    .line 968
    return-void

    .line 967
    :catchall_67
    move-exception v1

    monitor-exit v0
    :try_end_69
    .catchall {:try_start_52 .. :try_end_69} :catchall_67

    throw v1
.end method

.method private blacklist reparentSurfacePackage(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControlViewHost$SurfacePackage;)V
    .registers 5
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "p"    # Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 2107
    invoke-virtual {p2}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    .line 2108
    .local v0, "sc":Landroid/view/SurfaceControl;
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_1a

    .line 2111
    :cond_d
    invoke-direct {p0, p2}, Landroid/view/SurfaceView;->initEmbeddedHierarchyForAccessibility(Landroid/view/SurfaceControlViewHost$SurfacePackage;)V

    .line 2112
    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v0, v1}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 2113
    return-void

    .line 2109
    :cond_1a
    :goto_1a
    return-void
.end method

.method private blacklist replacePositionUpdateListener(II)V
    .registers 5
    .param p1, "surfaceWidth"    # I
    .param p2, "surfaceHeight"    # I

    .line 978
    iget-object v0, p0, Landroid/view/SurfaceView;->mPositionListener:Landroid/view/SurfaceView$SurfaceViewPositionUpdateListener;

    if-eqz v0, :cond_b

    .line 979
    iget-object v0, p0, Landroid/view/SurfaceView;->mRenderNode:Landroid/graphics/RenderNode;

    iget-object v1, p0, Landroid/view/SurfaceView;->mPositionListener:Landroid/view/SurfaceView$SurfaceViewPositionUpdateListener;

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->removePositionUpdateListener(Landroid/graphics/RenderNode$PositionUpdateListener;)V

    .line 981
    :cond_b
    new-instance v0, Landroid/view/SurfaceView$SurfaceViewPositionUpdateListener;

    invoke-direct {v0, p0, p1, p2}, Landroid/view/SurfaceView$SurfaceViewPositionUpdateListener;-><init>(Landroid/view/SurfaceView;II)V

    iput-object v0, p0, Landroid/view/SurfaceView;->mPositionListener:Landroid/view/SurfaceView$SurfaceViewPositionUpdateListener;

    .line 982
    iget-object v0, p0, Landroid/view/SurfaceView;->mRenderNode:Landroid/graphics/RenderNode;

    iget-object v1, p0, Landroid/view/SurfaceView;->mPositionListener:Landroid/view/SurfaceView$SurfaceViewPositionUpdateListener;

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->addPositionUpdateListener(Landroid/graphics/RenderNode$PositionUpdateListener;)V

    .line 983
    return-void
.end method

.method private blacklist requestEmbeddedFocus(Z)V
    .registers 6
    .param p1, "gainFocus"    # Z

    .line 2206
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 2207
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    if-eqz v1, :cond_37

    if-nez v0, :cond_b

    goto :goto_37

    .line 2211
    :cond_b
    :try_start_b
    iget-object v1, v0, Landroid/view/ViewRootImpl;->mWindowSession:Landroid/view/IWindowSession;

    iget-object v2, v0, Landroid/view/ViewRootImpl;->mWindow:Landroid/view/ViewRootImpl$W;

    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 2212
    invoke-virtual {v3}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->getInputTransferToken()Landroid/window/InputTransferToken;

    move-result-object v3

    .line 2211
    invoke-interface {v1, v2, v3, p1}, Landroid/view/IWindowSession;->grantEmbeddedWindowFocus(Landroid/view/IWindow;Landroid/window/InputTransferToken;Z)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_18} :catch_19

    .line 2216
    goto :goto_36

    .line 2213
    :catch_19
    move-exception v1

    .line 2214
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "Exception requesting focus on embedded window"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SurfaceView"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2217
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_36
    return-void

    .line 2208
    :cond_37
    :goto_37
    return-void
.end method

.method private blacklist requiresSurfaceControlCreation(ZZ)Z
    .registers 7
    .param p1, "formatChanged"    # Z
    .param p2, "visibleChanged"    # Z

    .line 1110
    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceLifecycleStrategy:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_14

    .line 1111
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_d

    if-eqz p1, :cond_12

    :cond_d
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    if-eqz v0, :cond_12

    goto :goto_13

    :cond_12
    move v2, v3

    :goto_13
    return v2

    .line 1114
    :cond_14
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_1c

    if-nez p1, :cond_1c

    if-eqz p2, :cond_21

    :cond_1c
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    if-eqz v0, :cond_21

    goto :goto_22

    :cond_21
    move v2, v3

    :goto_22
    return v2
.end method

.method private greylist-max-o runOnUiThread(Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "runnable"    # Ljava/lang/Runnable;

    .line 1735
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    .line 1736
    .local v0, "handler":Landroid/os/Handler;
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_14

    .line 1737
    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_17

    .line 1739
    :cond_14
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1741
    :goto_17
    return-void
.end method

.method private blacklist setBufferSize(Landroid/view/SurfaceControl$Transaction;)V
    .registers 7
    .param p1, "transaction"    # Landroid/view/SurfaceControl$Transaction;

    .line 1453
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    iget v1, p0, Landroid/view/SurfaceView;->mTransformHint:I

    invoke-virtual {v0, v1}, Landroid/view/SurfaceControl;->setTransformHint(I)V

    .line 1454
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    if-eqz v0, :cond_18

    .line 1455
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastSurfaceControl:Landroid/view/SurfaceControl;

    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iget v3, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    iget v4, p0, Landroid/view/SurfaceView;->mFormat:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/BLASTBufferQueue;->update(Landroid/view/SurfaceControl;III)V

    .line 1458
    :cond_18
    return-void
.end method

.method private blacklist setWindowStopped(Z)V
    .registers 4
    .param p1, "stopped"    # Z

    .line 439
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 440
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setWindowStopped,stopped:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",stopped:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SurfaceView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    :cond_29
    iput-boolean p1, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    .line 444
    invoke-direct {p0}, Landroid/view/SurfaceView;->updateRequestedVisibility()V

    .line 445
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 446
    return-void
.end method

.method private blacklist surfaceShouldExist()Z
    .registers 5

    .line 1118
    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceLifecycleStrategy:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_9

    move v0, v2

    goto :goto_a

    :cond_9
    move v0, v3

    .line 1120
    .local v0, "respectVisibility":Z
    :goto_a
    iget-boolean v1, p0, Landroid/view/SurfaceView;->mVisible:Z

    if-nez v1, :cond_16

    if-nez v0, :cond_15

    iget-boolean v1, p0, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    if-eqz v1, :cond_15

    goto :goto_16

    :cond_15
    move v2, v3

    :cond_16
    :goto_16
    return v2
.end method

.method private blacklist updateBackgroundColor(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;
    .registers 7
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 923
    iget v0, p0, Landroid/view/SurfaceView;->mBackgroundColor:I

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    iget v2, p0, Landroid/view/SurfaceView;->mBackgroundColor:I

    .line 924
    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget v3, p0, Landroid/view/SurfaceView;->mBackgroundColor:I

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v4, 0x0

    aput v0, v1, v4

    const/4 v0, 0x1

    aput v2, v1, v0

    const/4 v0, 0x2

    aput v3, v1, v0

    move-object v0, v1

    .line 925
    .local v0, "colorComponents":[F
    iget-object v1, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v1, v0}, Landroid/view/SurfaceControl$Transaction;->setColor(Landroid/view/SurfaceControl;[F)Landroid/view/SurfaceControl$Transaction;

    .line 926
    return-object p1
.end method

.method private blacklist updateBackgroundVisibility(Landroid/view/SurfaceControl$Transaction;)V
    .registers 3
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 911
    iget-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    if-nez v0, :cond_5

    .line 912
    return-void

    .line 914
    :cond_5
    iget v0, p0, Landroid/view/SurfaceView;->mSubLayer:I

    if-gez v0, :cond_19

    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_19

    iget-boolean v0, p0, Landroid/view/SurfaceView;->mDisableBackgroundLayer:Z

    if-nez v0, :cond_19

    .line 916
    iget-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v0}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    goto :goto_1e

    .line 918
    :cond_19
    iget-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v0}, Landroid/view/SurfaceControl$Transaction;->hide(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 920
    :goto_1e
    return-void
.end method

.method private greylist-max-o updateOpaqueFlag()V
    .registers 2

    .line 903
    iget v0, p0, Landroid/view/SurfaceView;->mRequestedFormat:I

    invoke-static {v0}, Landroid/graphics/PixelFormat;->formatHasAlpha(I)Z

    move-result v0

    if-nez v0, :cond_f

    .line 904
    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    or-int/lit16 v0, v0, 0x400

    iput v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    goto :goto_15

    .line 906
    :cond_f
    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    and-int/lit16 v0, v0, -0x401

    iput v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    .line 908
    :goto_15
    return-void
.end method

.method private blacklist updateRelativeZ(Landroid/view/SurfaceControl$Transaction;)V
    .registers 6
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 2046
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 2047
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    if-nez v0, :cond_7

    .line 2049
    return-void

    .line 2051
    :cond_7
    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v1

    .line 2052
    .local v1, "viewRootControl":Landroid/view/SurfaceControl;
    iget-object v2, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    const/high16 v3, -0x80000000

    invoke-virtual {p1, v2, v1, v3}, Landroid/view/SurfaceControl$Transaction;->setRelativeLayer(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    .line 2053
    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget v3, p0, Landroid/view/SurfaceView;->mSubLayer:I

    invoke-virtual {p1, v2, v1, v3}, Landroid/view/SurfaceControl$Transaction;->setRelativeLayer(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    .line 2054
    return-void
.end method

.method private greylist-max-o updateRequestedVisibility()V
    .registers 2

    .line 435
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mViewVisibility:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Landroid/view/SurfaceView;->mWindowVisibility:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    .line 436
    return-void
.end method


# virtual methods
.method public whitelist applyTransactionToFrame(Landroid/view/SurfaceControl$Transaction;)V
    .registers 7
    .param p1, "transaction"    # Landroid/view/SurfaceControl$Transaction;

    .line 2254
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControlLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2255
    :try_start_3
    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    if-eqz v1, :cond_17

    .line 2259
    iget-object v1, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    invoke-virtual {v1}, Landroid/graphics/BLASTBufferQueue;->getLastAcquiredFrameNum()J

    move-result-wide v1

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    .line 2260
    .local v1, "frameNumber":J
    iget-object v3, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    invoke-virtual {v3, p1, v1, v2}, Landroid/graphics/BLASTBufferQueue;->mergeWithNextTransaction(Landroid/view/SurfaceControl$Transaction;J)V

    .line 2261
    .end local v1    # "frameNumber":J
    monitor-exit v0

    .line 2262
    return-void

    .line 2256
    :cond_17
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Surface does not exist!"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/view/SurfaceView;
    .end local p1    # "transaction":Landroid/view/SurfaceControl$Transaction;
    throw v1

    .line 2261
    .restart local p0    # "this":Landroid/view/SurfaceView;
    .restart local p1    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :catchall_1f
    move-exception v1

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw v1
.end method

.method protected whitelist dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 4
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 630
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mDrawFinished:Z

    if-eqz v0, :cond_14

    invoke-direct {p0}, Landroid/view/SurfaceView;->isAboveParent()Z

    move-result v0

    if-nez v0, :cond_14

    .line 632
    iget v0, p0, Landroid/view/SurfaceView;->mPrivateFlags:I

    const/16 v1, 0x80

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_14

    .line 634
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->clearSurfaceViewPort(Landroid/graphics/Canvas;)V

    .line 637
    :cond_14
    invoke-super {p0, p1}, Landroid/view/View;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 638
    return-void
.end method

.method public whitelist draw(Landroid/graphics/Canvas;)V
    .registers 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 618
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mDrawFinished:Z

    if-eqz v0, :cond_13

    invoke-direct {p0}, Landroid/view/SurfaceView;->isAboveParent()Z

    move-result v0

    if-nez v0, :cond_13

    .line 620
    iget v0, p0, Landroid/view/SurfaceView;->mPrivateFlags:I

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_13

    .line 622
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->clearSurfaceViewPort(Landroid/graphics/Canvas;)V

    .line 625
    :cond_13
    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 626
    return-void
.end method

.method public whitelist gatherTransparentRegion(Landroid/graphics/Region;)Z
    .registers 13
    .param p1, "region"    # Landroid/graphics/Region;

    .line 591
    invoke-direct {p0}, Landroid/view/SurfaceView;->isAboveParent()Z

    move-result v0

    if-nez v0, :cond_4a

    iget-boolean v0, p0, Landroid/view/SurfaceView;->mDrawFinished:Z

    if-nez v0, :cond_b

    goto :goto_4a

    .line 595
    :cond_b
    const/4 v0, 0x1

    .line 596
    .local v0, "opaque":Z
    iget v1, p0, Landroid/view/SurfaceView;->mPrivateFlags:I

    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_17

    .line 598
    invoke-super {p0, p1}, Landroid/view/View;->gatherTransparentRegion(Landroid/graphics/Region;)Z

    move-result v0

    goto :goto_40

    .line 599
    :cond_17
    if-eqz p1, :cond_40

    .line 600
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v1

    .line 601
    .local v1, "w":I
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v2

    .line 602
    .local v2, "h":I
    if-lez v1, :cond_40

    if-lez v2, :cond_40

    .line 603
    iget-object v3, p0, Landroid/view/SurfaceView;->mLocation:[I

    invoke-virtual {p0, v3}, Landroid/view/SurfaceView;->getLocationInWindow([I)V

    .line 605
    iget-object v3, p0, Landroid/view/SurfaceView;->mLocation:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    .line 606
    .local v3, "l":I
    iget-object v4, p0, Landroid/view/SurfaceView;->mLocation:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    .line 607
    .local v4, "t":I
    add-int v8, v3, v1

    add-int v9, v4, v2

    sget-object v10, Landroid/graphics/Region$Op;->UNION:Landroid/graphics/Region$Op;

    move-object v5, p1

    move v6, v3

    move v7, v4

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Region;->op(IIIILandroid/graphics/Region$Op;)Z

    .line 610
    .end local v1    # "w":I
    .end local v2    # "h":I
    .end local v3    # "l":I
    .end local v4    # "t":I
    :cond_40
    :goto_40
    iget v1, p0, Landroid/view/SurfaceView;->mRequestedFormat:I

    invoke-static {v1}, Landroid/graphics/PixelFormat;->formatHasAlpha(I)Z

    move-result v1

    if-eqz v1, :cond_49

    .line 611
    const/4 v0, 0x0

    .line 613
    :cond_49
    return v0

    .line 592
    .end local v0    # "opaque":Z
    :cond_4a
    :goto_4a
    invoke-super {p0, p1}, Landroid/view/View;->gatherTransparentRegion(Landroid/graphics/Region;)Z

    move-result v0

    return v0
.end method

.method public blacklist getCornerRadius()F
    .registers 2

    .line 733
    iget v0, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    return v0
.end method

.method public whitelist getHolder()Landroid/view/SurfaceHolder;
    .registers 2

    .line 431
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    return-object v0
.end method

.method public whitelist getHostToken()Landroid/os/IBinder;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2005
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 2006
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    if-nez v0, :cond_8

    .line 2007
    const/4 v1, 0x0

    return-object v1

    .line 2009
    :cond_8
    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->getInputToken()Landroid/os/IBinder;

    move-result-object v1

    return-object v1
.end method

.method public whitelist getImportantForAccessibility()I
    .registers 3

    .line 2129
    invoke-super {p0}, Landroid/view/View;->getImportantForAccessibility()I

    move-result v0

    .line 2133
    .local v0, "mode":I
    iget-object v1, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

    if-eqz v1, :cond_10

    iget-object v1, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

    invoke-virtual {v1}, Landroid/view/RemoteAccessibilityController;->connected()Z

    move-result v1

    if-eqz v1, :cond_12

    :cond_10
    if-eqz v0, :cond_13

    .line 2135
    :cond_12
    return v0

    .line 2137
    :cond_13
    const/4 v1, 0x1

    return v1
.end method

.method public blacklist getName()Ljava/lang/String;
    .registers 5

    .line 1338
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 1339
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    if-nez v0, :cond_9

    const-string v1, "detached"

    goto :goto_11

    :cond_9
    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1340
    .local v1, "viewRootName":Ljava/lang/String;
    :goto_11
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SurfaceView["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public whitelist getSurfaceControl()Landroid/view/SurfaceControl;
    .registers 2

    .line 1993
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    return-object v0
.end method

.method public blacklist getSurfaceRenderPosition()Landroid/graphics/Rect;
    .registers 2

    .line 1589
    iget-object v0, p0, Landroid/view/SurfaceView;->mRTLastReportedPosition:Landroid/graphics/Rect;

    return-object v0
.end method

.method public whitelist hasOverlappingRendering()Z
    .registers 2

    .line 685
    const/4 v0, 0x0

    return v0
.end method

.method public greylist isFixedSize()Z
    .registers 3

    .line 1754
    iget v0, p0, Landroid/view/SurfaceView;->mRequestedWidth:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_c

    iget v0, p0, Landroid/view/SurfaceView;->mRequestedHeight:I

    if-eq v0, v1, :cond_a

    goto :goto_c

    :cond_a
    const/4 v0, 0x0

    goto :goto_d

    :cond_c
    :goto_c
    const/4 v0, 0x1

    :goto_d
    return v0
.end method

.method public blacklist isZOrderedOnTop()Z
    .registers 2

    .line 782
    iget v0, p0, Landroid/view/SurfaceView;->mRequestedSubLayer:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method protected whitelist onAttachedToWindow()V
    .registers 4

    .line 450
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 451
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z

    if-eqz v0, :cond_e

    .line 452
    const-string v0, "SurfaceView"

    const-string v1, "onAttachedToWindow"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    :cond_e
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewRootImpl;->addSurfaceChangedCallback(Landroid/view/ViewRootImpl$SurfaceChangedCallback;)V

    .line 456
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    .line 458
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getVisibility()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_20

    move v0, v2

    :cond_20
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mViewVisibility:Z

    .line 459
    invoke-direct {p0}, Landroid/view/SurfaceView;->updateRequestedVisibility()V

    .line 461
    iput-boolean v2, p0, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    .line 462
    iget-object v0, p0, Landroid/view/SurfaceView;->mParent:Landroid/view/ViewParent;

    invoke-interface {v0, p0}, Landroid/view/ViewParent;->requestTransparentRegion(Landroid/view/View;)V

    .line 463
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mGlobalListenersAdded:Z

    if-nez v0, :cond_40

    .line 464
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 465
    .local v0, "observer":Landroid/view/ViewTreeObserver;
    iget-object v1, p0, Landroid/view/SurfaceView;->mScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 466
    iget-object v1, p0, Landroid/view/SurfaceView;->mDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 467
    iput-boolean v2, p0, Landroid/view/SurfaceView;->mGlobalListenersAdded:Z

    .line 469
    .end local v0    # "observer":Landroid/view/ViewTreeObserver;
    :cond_40
    return-void
.end method

.method protected whitelist onDetachedFromWindow()V
    .registers 6

    .line 538
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 544
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    if-eqz v0, :cond_9

    .line 545
    invoke-virtual {v0, p0}, Landroid/view/ViewRootImpl;->removeSurfaceChangedCallback(Landroid/view/ViewRootImpl$SurfaceChangedCallback;)V

    .line 547
    :cond_9
    sget-boolean v1, Landroid/view/SurfaceView;->DEBUG:Z

    const-string v2, "SurfaceView"

    if-eqz v1, :cond_14

    .line 548
    const-string v1, "onDetachedFromWindow"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    :cond_14
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    .line 552
    iget-boolean v3, p0, Landroid/view/SurfaceView;->mGlobalListenersAdded:Z

    if-eqz v3, :cond_2b

    .line 553
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    .line 554
    .local v3, "observer":Landroid/view/ViewTreeObserver;
    iget-object v4, p0, Landroid/view/SurfaceView;->mScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    invoke-virtual {v3, v4}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 555
    iget-object v4, p0, Landroid/view/SurfaceView;->mDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v3, v4}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 556
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mGlobalListenersAdded:Z

    .line 558
    .end local v3    # "observer":Landroid/view/ViewTreeObserver;
    :cond_2b
    sget-boolean v3, Landroid/view/SurfaceView;->DEBUG:Z

    if-eqz v3, :cond_49

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Detaching SV"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    :cond_49
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    .line 562
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 563
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Landroid/view/SurfaceView;->releaseSurfaces(Z)V

    .line 565
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mHaveFrame:Z

    .line 566
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 567
    return-void
.end method

.method protected whitelist onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 4
    .param p1, "gainFocus"    # Z
    .param p2, "direction"    # I
    .param p3, "previouslyFocusedRect"    # Landroid/graphics/Rect;

    .line 2201
    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    .line 2202
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->requestEmbeddedFocus(Z)V

    .line 2203
    return-void
.end method

.method public blacklist onInitializeAccessibilityNodeInfoInternal(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 3
    .param p1, "info"    # Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 2118
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfoInternal(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 2119
    iget-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

    invoke-virtual {v0}, Landroid/view/RemoteAccessibilityController;->connected()Z

    move-result v0

    if-nez v0, :cond_c

    .line 2120
    return-void

    .line 2124
    :cond_c
    iget-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

    invoke-virtual {v0}, Landroid/view/RemoteAccessibilityController;->getLeashToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/os/IBinder;)V

    .line 2125
    return-void
.end method

.method protected whitelist onMeasure(II)V
    .registers 6
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .line 571
    iget v0, p0, Landroid/view/SurfaceView;->mRequestedWidth:I

    const/4 v1, 0x0

    if-ltz v0, :cond_c

    .line 572
    iget v0, p0, Landroid/view/SurfaceView;->mRequestedWidth:I

    invoke-static {v0, p1, v1}, Landroid/view/SurfaceView;->resolveSizeAndState(III)I

    move-result v0

    goto :goto_10

    .line 573
    :cond_c
    invoke-static {v1, p1}, Landroid/view/SurfaceView;->getDefaultSize(II)I

    move-result v0

    :goto_10
    nop

    .line 574
    .local v0, "width":I
    iget v2, p0, Landroid/view/SurfaceView;->mRequestedHeight:I

    if-ltz v2, :cond_1c

    .line 575
    iget v2, p0, Landroid/view/SurfaceView;->mRequestedHeight:I

    invoke-static {v2, p2, v1}, Landroid/view/SurfaceView;->resolveSizeAndState(III)I

    move-result v1

    goto :goto_20

    .line 576
    :cond_1c
    invoke-static {v1, p2}, Landroid/view/SurfaceView;->getDefaultSize(II)I

    move-result v1

    :goto_20
    nop

    .line 577
    .local v1, "height":I
    invoke-virtual {p0, v0, v1}, Landroid/view/SurfaceView;->setMeasuredDimension(II)V

    .line 578
    return-void
.end method

.method protected whitelist onSetAlpha(I)Z
    .registers 4
    .param p1, "alpha"    # I

    .line 522
    iget v0, p0, Landroid/view/SurfaceView;->mAlpha:F

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-eq v0, p1, :cond_e

    .line 523
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 525
    :cond_e
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist onSetSurfacePositionAndScale(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;IIFF)V
    .registers 15
    .param p1, "transaction"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "surface"    # Landroid/view/SurfaceControl;
    .param p3, "positionLeft"    # I
    .param p4, "positionTop"    # I
    .param p5, "postScaleX"    # F
    .param p6, "postScaleY"    # F

    .line 1563
    int-to-float v0, p3

    int-to-float v1, p4

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/SurfaceControl$Transaction;->setPosition(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 1564
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    move-object v3, p2

    move v4, p5

    move v7, p6

    invoke-virtual/range {v2 .. v7}, Landroid/view/SurfaceControl$Transaction;->setMatrix(Landroid/view/SurfaceControl;FFFF)Landroid/view/SurfaceControl$Transaction;

    .line 1566
    return-void
.end method

.method protected whitelist onWindowVisibilityChanged(I)V
    .registers 3
    .param p1, "visibility"    # I

    .line 473
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 474
    if-nez p1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mWindowVisibility:Z

    .line 475
    invoke-direct {p0}, Landroid/view/SurfaceView;->updateRequestedVisibility()V

    .line 476
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 477
    return-void
.end method

.method blacklist performCollectViewAttributes(Landroid/view/View$AttachInfo;I)V
    .registers 7
    .param p1, "attachInfo"    # Landroid/view/View$AttachInfo;
    .param p2, "visibility"    # I

    .line 2266
    invoke-super {p0, p1, p2}, Landroid/view/View;->performCollectViewAttributes(Landroid/view/View$AttachInfo;I)V

    .line 2267
    iget-object v0, p0, Landroid/view/SurfaceView;->mEmbeddedWindowParams:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 2268
    return-void

    .line 2271
    :cond_c
    iget-object v0, p0, Landroid/view/SurfaceView;->mEmbeddedWindowParams:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    .line 2272
    .local v1, "embeddedWindowAttr":Landroid/view/WindowManager$LayoutParams;
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v3, 0x80

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_29

    .line 2273
    const/4 v0, 0x1

    iput-boolean v0, p1, Landroid/view/View$AttachInfo;->mKeepScreenOn:Z

    .line 2274
    goto :goto_2a

    .line 2276
    .end local v1    # "embeddedWindowAttr":Landroid/view/WindowManager$LayoutParams;
    :cond_29
    goto :goto_12

    .line 2277
    :cond_2a
    :goto_2a
    return-void
.end method

.method public blacklist requestUpdateSurfacePositionAndScale()V
    .registers 9

    .line 1570
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-nez v0, :cond_5

    .line 1571
    return-void

    .line 1573
    :cond_5
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 1574
    .local v0, "transaction":Landroid/view/SurfaceControl$Transaction;
    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget-object v1, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v4, v1, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v5, v1, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 1577
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    int-to-float v2, v2

    div-float v6, v1, v2

    iget-object v1, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 1578
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    int-to-float v2, v2

    div-float v7, v1, v2

    .line 1574
    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v7}, Landroid/view/SurfaceView;->onSetSurfacePositionAndScale(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;IIFF)V

    .line 1579
    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->applyTransactionOnVriDraw(Landroid/view/SurfaceControl$Transaction;)V

    .line 1580
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 1581
    return-void
.end method

.method public whitelist setAlpha(F)V
    .registers 4
    .param p1, "alpha"    # F

    .line 513
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z

    if-eqz v0, :cond_24

    .line 514
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " setAlpha: alpha="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SurfaceView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    :cond_24
    invoke-super {p0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 518
    return-void
.end method

.method public whitelist setChildSurfacePackage(Landroid/view/SurfaceControlViewHost$SurfacePackage;)V
    .registers 7
    .param p1, "p"    # Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 2080
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 2081
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    invoke-virtual {v0}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    goto :goto_d

    :cond_c
    move-object v0, v1

    .line 2082
    .local v0, "lastSc":Landroid/view/SurfaceControl;
    :goto_d
    new-instance v2, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v2}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 2083
    .local v2, "transaction":Landroid/view/SurfaceControl$Transaction;
    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v3, :cond_26

    .line 2084
    if-eqz v0, :cond_20

    .line 2085
    invoke-virtual {v2, v0, v1}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 2086
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    invoke-virtual {v1}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->release()V

    .line 2088
    :cond_20
    invoke-direct {p0, v2, p1}, Landroid/view/SurfaceView;->reparentSurfacePackage(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControlViewHost$SurfacePackage;)V

    .line 2089
    invoke-direct {p0, v2}, Landroid/view/SurfaceView;->applyTransactionOnVriDraw(Landroid/view/SurfaceControl$Transaction;)V

    .line 2091
    :cond_26
    iput-object p1, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 2093
    :try_start_28
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    invoke-virtual {v1}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->getRemoteInterface()Landroid/view/ISurfaceControlViewHost;

    move-result-object v1

    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfaceControlViewHostParent:Landroid/view/ISurfaceControlViewHostParent;

    invoke-interface {v1, v3}, Landroid/view/ISurfaceControlViewHost;->attachParentInterface(Landroid/view/ISurfaceControlViewHostParent;)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_33} :catch_34

    .line 2097
    goto :goto_3c

    .line 2095
    :catch_34
    move-exception v1

    .line 2096
    .local v1, "e":Landroid/os/RemoteException;
    const-string v3, "SurfaceView"

    const-string v4, "Failed to attach parent interface to SCVH. Likely SCVH is already dead."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2099
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_3c
    invoke-virtual {p0}, Landroid/view/SurfaceView;->isFocused()Z

    move-result v1

    if-eqz v1, :cond_46

    .line 2100
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Landroid/view/SurfaceView;->requestEmbeddedFocus(Z)V

    .line 2102
    :cond_46
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 2103
    return-void
.end method

.method public whitelist setClipBounds(Landroid/graphics/Rect;)V
    .registers 6
    .param p1, "clipBounds"    # Landroid/graphics/Rect;

    .line 654
    invoke-super {p0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 656
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mRtDrivenClipping:Z

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Landroid/view/SurfaceView;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 657
    return-void

    .line 660
    :cond_e
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mClipSurfaceToBounds:Z

    if-eqz v0, :cond_50

    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-nez v0, :cond_17

    goto :goto_50

    .line 666
    :cond_17
    iget v0, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_27

    invoke-direct {p0}, Landroid/view/SurfaceView;->isAboveParent()Z

    move-result v0

    if-nez v0, :cond_27

    .line 667
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 670
    :cond_27
    iget-object v0, p0, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_33

    .line 671
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget-object v1, p0, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_3d

    .line 673
    :cond_33
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v1, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 675
    :goto_3d
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 676
    .local v0, "transaction":Landroid/view/SurfaceControl$Transaction;
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget-object v2, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;Landroid/graphics/Rect;)Landroid/view/SurfaceControl$Transaction;

    .line 677
    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->applyTransactionOnVriDraw(Landroid/view/SurfaceControl$Transaction;)V

    .line 678
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 679
    return-void

    .line 661
    .end local v0    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :cond_50
    :goto_50
    return-void
.end method

.method public blacklist setCornerRadius(F)V
    .registers 4
    .param p1, "cornerRadius"    # F

    .line 717
    iput p1, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    .line 718
    iget v0, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_22

    iget-object v0, p0, Landroid/view/SurfaceView;->mRoundedViewportPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_22

    .line 719
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Landroid/view/SurfaceView;->mRoundedViewportPaint:Landroid/graphics/Paint;

    .line 720
    iget-object v0, p0, Landroid/view/SurfaceView;->mRoundedViewportPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/BlendMode;->CLEAR:Landroid/graphics/BlendMode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 721
    iget-object v0, p0, Landroid/view/SurfaceView;->mRoundedViewportPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 723
    :cond_22
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 724
    return-void
.end method

.method public whitelist setDesiredHdrHeadroom(F)V
    .registers 5
    .param p1, "desiredHeadroom"    # F

    .line 888
    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 892
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_32

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_19

    const v0, 0x461c4000    # 10000.0f

    cmpl-float v0, p1, v0

    if-gtz v0, :cond_19

    goto :goto_32

    .line 893
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "desiredHeadroom must be 0.0 or in the range [1.0, 10000.0f], received: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 897
    :cond_32
    :goto_32
    iput p1, p0, Landroid/view/SurfaceView;->mRequestedHdrHeadroom:F

    .line 898
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 899
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 900
    return-void

    .line 889
    :cond_3b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "desiredHeadroom must be finite: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setEnableSurfaceClipping(Z)V
    .registers 2
    .param p1, "enabled"    # Z

    .line 648
    iput-boolean p1, p0, Landroid/view/SurfaceView;->mClipSurfaceToBounds:Z

    .line 649
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 650
    return-void
.end method

.method protected greylist setFrame(IIII)Z
    .registers 6
    .param p1, "left"    # I
    .param p2, "top"    # I
    .param p3, "right"    # I
    .param p4, "bottom"    # I

    .line 584
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->setFrame(IIII)Z

    move-result v0

    .line 585
    .local v0, "result":Z
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 586
    return v0
.end method

.method public greylist-max-o setResizeBackgroundColor(I)V
    .registers 3
    .param p1, "bgColor"    # I

    .line 1769
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 1770
    .local v0, "transaction":Landroid/view/SurfaceControl$Transaction;
    invoke-virtual {p0, v0, p1}, Landroid/view/SurfaceView;->setResizeBackgroundColor(Landroid/view/SurfaceControl$Transaction;I)V

    .line 1771
    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->applyTransactionOnVriDraw(Landroid/view/SurfaceControl$Transaction;)V

    .line 1772
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 1773
    return-void
.end method

.method public blacklist setResizeBackgroundColor(Landroid/view/SurfaceControl$Transaction;I)V
    .registers 4
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "bgColor"    # I

    .line 1781
    iget-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    if-nez v0, :cond_5

    .line 1782
    return-void

    .line 1784
    :cond_5
    iput p2, p0, Landroid/view/SurfaceView;->mBackgroundColor:I

    .line 1785
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->updateBackgroundColor(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    .line 1786
    return-void
.end method

.method public whitelist setSecure(Z)V
    .registers 3
    .param p1, "isSecure"    # Z

    .line 842
    if-eqz p1, :cond_9

    .line 843
    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    goto :goto_f

    .line 845
    :cond_9
    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    and-int/lit16 v0, v0, -0x81

    iput v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    .line 847
    :goto_f
    return-void
.end method

.method public whitelist setSurfaceLifecycle(I)V
    .registers 2
    .param p1, "lifecycleStrategy"    # I

    .line 859
    iput p1, p0, Landroid/view/SurfaceView;->mRequestedSurfaceLifecycleStrategy:I

    .line 860
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 861
    return-void
.end method

.method public blacklist setUseAlpha()V
    .registers 1

    .line 508
    return-void
.end method

.method public whitelist setVisibility(I)V
    .registers 5
    .param p1, "visibility"    # I

    .line 481
    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 482
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_9

    move v2, v0

    goto :goto_a

    :cond_9
    move v2, v1

    :goto_a
    iput-boolean v2, p0, Landroid/view/SurfaceView;->mViewVisibility:Z

    .line 483
    iget-boolean v2, p0, Landroid/view/SurfaceView;->mWindowVisibility:Z

    if-eqz v2, :cond_19

    iget-boolean v2, p0, Landroid/view/SurfaceView;->mViewVisibility:Z

    if-eqz v2, :cond_19

    iget-boolean v2, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    if-nez v2, :cond_19

    goto :goto_1a

    :cond_19
    move v0, v1

    .line 484
    .local v0, "newRequestedVisible":Z
    :goto_1a
    iget-boolean v1, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    if-eq v0, v1, :cond_21

    .line 491
    invoke-virtual {p0}, Landroid/view/SurfaceView;->requestLayout()V

    .line 493
    :cond_21
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    .line 494
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 495
    return-void
.end method

.method public whitelist setZOrderMediaOverlay(Z)V
    .registers 3
    .param p1, "isMediaOverlay"    # Z

    .line 748
    if-eqz p1, :cond_4

    .line 749
    const/4 v0, -0x1

    goto :goto_5

    :cond_4
    const/4 v0, -0x2

    :goto_5
    iput v0, p0, Landroid/view/SurfaceView;->mRequestedSubLayer:I

    .line 750
    return-void
.end method

.method public whitelist setZOrderOnTop(Z)V
    .registers 4
    .param p1, "onTop"    # Z

    .line 771
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v1, 0x1d

    if-le v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 773
    .local v0, "allowDynamicChange":Z
    :goto_11
    invoke-virtual {p0, p1, v0}, Landroid/view/SurfaceView;->setZOrderedOnTop(ZZ)Z

    .line 774
    return-void
.end method

.method public blacklist setZOrderedOnTop(ZZ)Z
    .registers 6
    .param p1, "onTop"    # Z
    .param p2, "allowDynamicChange"    # Z

    .line 803
    if-eqz p1, :cond_4

    .line 804
    const/4 v0, 0x1

    .local v0, "subLayer":I
    goto :goto_5

    .line 806
    .end local v0    # "subLayer":I
    :cond_4
    const/4 v0, -0x2

    .line 808
    .restart local v0    # "subLayer":I
    :goto_5
    iget v1, p0, Landroid/view/SurfaceView;->mRequestedSubLayer:I

    const/4 v2, 0x0

    if-ne v1, v0, :cond_b

    .line 809
    return v2

    .line 811
    :cond_b
    iput v0, p0, Landroid/view/SurfaceView;->mRequestedSubLayer:I

    .line 813
    if-nez p2, :cond_10

    .line 814
    return v2

    .line 816
    :cond_10
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    const/4 v2, 0x1

    if-nez v1, :cond_16

    .line 817
    return v2

    .line 819
    :cond_16
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v1

    .line 820
    .local v1, "viewRoot":Landroid/view/ViewRootImpl;
    if-nez v1, :cond_1d

    .line 821
    return v2

    .line 824
    :cond_1d
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 825
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 826
    return v2
.end method

.method public blacklist surfaceCreated(Landroid/view/SurfaceControl$Transaction;)V
    .registers 3
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 2019
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->setWindowStopped(Z)V

    .line 2020
    return-void
.end method

.method public blacklist surfaceDestroyed()V
    .registers 2

    .line 2029
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->setWindowStopped(Z)V

    .line 2030
    iget-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

    invoke-virtual {v0}, Landroid/view/RemoteAccessibilityController;->disassosciateHierarchy()V

    .line 2031
    return-void
.end method

.method public blacklist surfaceReplaced(Landroid/view/SurfaceControl$Transaction;)V
    .registers 3
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 2040
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_b

    iget-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_b

    .line 2041
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->updateRelativeZ(Landroid/view/SurfaceControl$Transaction;)V

    .line 2043
    :cond_b
    return-void
.end method

.method public blacklist syncNextFrame(Ljava/util/function/Consumer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/view/SurfaceControl$Transaction;",
            ">;)V"
        }
    .end annotation

    .line 2233
    .local p1, "t":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/view/SurfaceControl$Transaction;>;"
    iget-object v0, p0, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    invoke-virtual {v0, p1}, Landroid/graphics/BLASTBufferQueue;->syncNextTransaction(Ljava/util/function/Consumer;)Z

    .line 2234
    return-void
.end method

.method blacklist updateEmbeddedAccessibilityMatrix(Z)V
    .registers 6
    .param p1, "force"    # Z

    .line 2182
    iget-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

    invoke-virtual {v0}, Landroid/view/RemoteAccessibilityController;->connected()Z

    move-result v0

    if-nez v0, :cond_9

    .line 2183
    return-void

    .line 2185
    :cond_9
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Landroid/view/SurfaceView;->getBoundsOnScreen(Landroid/graphics/Rect;)V

    .line 2190
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget-object v1, p0, Landroid/view/SurfaceView;->mAttachInfo:Landroid/view/View$AttachInfo;

    iget v1, v1, Landroid/view/View$AttachInfo;->mWindowLeft:I

    neg-int v1, v1

    iget-object v2, p0, Landroid/view/SurfaceView;->mAttachInfo:Landroid/view/View$AttachInfo;

    iget v2, v2, Landroid/view/View$AttachInfo;->mWindowTop:I

    neg-int v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    .line 2191
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 2192
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v2, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 2193
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 2194
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 2193
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 2195
    iget-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityController:Landroid/view/RemoteAccessibilityController;

    iget-object v1, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1, p1}, Landroid/view/RemoteAccessibilityController;->setWindowMatrix(Landroid/graphics/Matrix;Z)V

    .line 2196
    return-void
.end method

.method protected greylist-max-o updateSurface()V
    .registers 41

    .line 1125
    move-object/from16 v10, p0

    const-string v11, " h="

    const-string v12, " w="

    iget-boolean v0, v10, Landroid/view/SurfaceView;->mHaveFrame:Z

    const-string v13, "SurfaceView"

    if-nez v0, :cond_2b

    .line 1126
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z

    if-eqz v0, :cond_2a

    .line 1127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " updateSurface: has no frame"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1129
    :cond_2a
    return-void

    .line 1131
    :cond_2b
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v14

    .line 1133
    .local v14, "viewRoot":Landroid/view/ViewRootImpl;
    if-nez v14, :cond_32

    .line 1134
    return-void

    .line 1137
    :cond_32
    iget-object v0, v14, Landroid/view/ViewRootImpl;->mSurface:Landroid/view/Surface;

    const/4 v15, 0x0

    if-eqz v0, :cond_6db

    iget-object v0, v14, Landroid/view/ViewRootImpl;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_43

    move-object/from16 v35, v14

    goto/16 :goto_6dd

    .line 1143
    :cond_43
    iget-object v9, v14, Landroid/view/ViewRootImpl;->mTranslator:Landroid/content/res/CompatibilityInfo$Translator;

    .line 1144
    .local v9, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    if-eqz v9, :cond_4c

    .line 1145
    iget-object v0, v10, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0, v9}, Landroid/view/Surface;->setCompatibilityTranslator(Landroid/content/res/CompatibilityInfo$Translator;)V

    .line 1148
    :cond_4c
    iget v0, v10, Landroid/view/SurfaceView;->mRequestedWidth:I

    .line 1149
    .local v0, "myWidth":I
    if-gtz v0, :cond_54

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v0

    .line 1150
    :cond_54
    iget v1, v10, Landroid/view/SurfaceView;->mRequestedHeight:I

    .line 1151
    .local v1, "myHeight":I
    if-gtz v1, :cond_5c

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v1

    .line 1153
    :cond_5c
    const/16 v2, 0xc8

    const/4 v8, 0x1

    if-le v0, v2, :cond_c3

    if-le v1, v2, :cond_c3

    iget-object v2, v10, Landroid/view/SurfaceView;->mSurfaceExt:Lcom/mediatek/view/SurfaceExt;

    invoke-virtual {v2}, Lcom/mediatek/view/SurfaceExt;->isResolutionTuningPackage()Z

    move-result v2

    if-eqz v2, :cond_c3

    .line 1154
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateSurface,myWidth="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",myHeight="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",xScale="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v10, Landroid/view/SurfaceView;->mSurfaceExt:Lcom/mediatek/view/SurfaceExt;

    .line 1155
    invoke-virtual {v3}, Lcom/mediatek/view/SurfaceExt;->getXScale()F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",yScale="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v10, Landroid/view/SurfaceView;->mSurfaceExt:Lcom/mediatek/view/SurfaceExt;

    .line 1156
    invoke-virtual {v3}, Lcom/mediatek/view/SurfaceExt;->getYScale()F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1154
    invoke-static {v13, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1157
    int-to-float v2, v0

    iget-object v3, v10, Landroid/view/SurfaceView;->mSurfaceExt:Lcom/mediatek/view/SurfaceExt;

    invoke-virtual {v3}, Lcom/mediatek/view/SurfaceExt;->getXScale()F

    move-result v3

    div-float/2addr v2, v3

    float-to-int v0, v2

    .line 1158
    int-to-float v2, v1

    iget-object v3, v10, Landroid/view/SurfaceView;->mSurfaceExt:Lcom/mediatek/view/SurfaceExt;

    invoke-virtual {v3}, Lcom/mediatek/view/SurfaceExt;->getYScale()F

    move-result v3

    div-float/2addr v2, v3

    float-to-int v1, v2

    .line 1159
    iput-boolean v8, v10, Landroid/view/SurfaceView;->isUseResolutiontuner:Z

    move v7, v0

    move v6, v1

    goto :goto_c5

    .line 1163
    :cond_c3
    move v7, v0

    move v6, v1

    .end local v0    # "myWidth":I
    .end local v1    # "myHeight":I
    .local v6, "myHeight":I
    .local v7, "myWidth":I
    :goto_c5
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getAlpha()F

    move-result v5

    .line 1164
    .local v5, "alpha":F
    iget v0, v10, Landroid/view/SurfaceView;->mFormat:I

    iget v1, v10, Landroid/view/SurfaceView;->mRequestedFormat:I

    if-eq v0, v1, :cond_d1

    move v0, v8

    goto :goto_d2

    :cond_d1
    move v0, v15

    :goto_d2
    move v4, v0

    .line 1165
    .local v4, "formatChanged":Z
    iget-boolean v0, v10, Landroid/view/SurfaceView;->mVisible:Z

    iget-boolean v1, v10, Landroid/view/SurfaceView;->mRequestedVisible:Z

    if-eq v0, v1, :cond_db

    move v0, v8

    goto :goto_dc

    :cond_db
    move v0, v15

    :goto_dc
    move v3, v0

    .line 1166
    .local v3, "visibleChanged":Z
    iget v0, v10, Landroid/view/SurfaceView;->mAlpha:F

    cmpl-float v0, v0, v5

    if-eqz v0, :cond_e5

    move v0, v8

    goto :goto_e6

    :cond_e5
    move v0, v15

    :goto_e6
    move v2, v0

    .line 1167
    .local v2, "alphaChanged":Z
    invoke-direct {v10, v4, v3}, Landroid/view/SurfaceView;->requiresSurfaceControlCreation(ZZ)Z

    move-result v1

    .line 1168
    .local v1, "creating":Z
    iget v0, v10, Landroid/view/SurfaceView;->mSurfaceWidth:I

    if-ne v0, v7, :cond_f6

    iget v0, v10, Landroid/view/SurfaceView;->mSurfaceHeight:I

    if-eq v0, v6, :cond_f4

    goto :goto_f6

    :cond_f4
    move v0, v15

    goto :goto_f7

    :cond_f6
    :goto_f6
    move v0, v8

    :goto_f7
    move/from16 v16, v0

    .line 1169
    .local v16, "sizeChanged":Z
    iget-boolean v0, v10, Landroid/view/SurfaceView;->mWindowVisibility:Z

    iget-boolean v8, v10, Landroid/view/SurfaceView;->mLastWindowVisibility:Z

    if-eq v0, v8, :cond_101

    const/4 v0, 0x1

    goto :goto_102

    :cond_101
    move v0, v15

    :goto_102
    move/from16 v18, v0

    .line 1170
    .local v18, "windowVisibleChanged":Z
    iget-object v0, v10, Landroid/view/SurfaceView;->mLocation:[I

    invoke-virtual {v10, v0}, Landroid/view/SurfaceView;->getLocationInWindow([I)V

    .line 1171
    iget v0, v10, Landroid/view/SurfaceView;->mWindowSpaceLeft:I

    iget-object v8, v10, Landroid/view/SurfaceView;->mLocation:[I

    aget v8, v8, v15

    if-ne v0, v8, :cond_11e

    iget v0, v10, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    iget-object v8, v10, Landroid/view/SurfaceView;->mLocation:[I

    const/16 v17, 0x1

    aget v8, v8, v17

    if-eq v0, v8, :cond_11c

    goto :goto_11e

    :cond_11c
    move v0, v15

    goto :goto_11f

    :cond_11e
    :goto_11e
    const/4 v0, 0x1

    :goto_11f
    move/from16 v19, v0

    .line 1173
    .local v19, "positionChanged":Z
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v0

    iget-object v8, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v8

    if-ne v0, v8, :cond_13c

    .line 1174
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v0

    iget-object v8, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {v8}, Landroid/graphics/Rect;->height()I

    move-result v8

    if-eq v0, v8, :cond_13a

    goto :goto_13c

    :cond_13a
    move v0, v15

    goto :goto_13d

    :cond_13c
    :goto_13c
    const/4 v0, 0x1

    :goto_13d
    move/from16 v20, v0

    .line 1175
    .local v20, "layoutSizeChanged":Z
    invoke-virtual {v14}, Landroid/view/ViewRootImpl;->getBufferTransformHint()I

    move-result v0

    iget v8, v10, Landroid/view/SurfaceView;->mTransformHint:I

    if-eq v0, v8, :cond_14d

    iget-boolean v0, v10, Landroid/view/SurfaceView;->mRequestedVisible:Z

    if-eqz v0, :cond_14d

    const/4 v0, 0x1

    goto :goto_14e

    :cond_14d
    move v0, v15

    :goto_14e
    move v8, v0

    .line 1177
    .local v8, "hintChanged":Z
    iget v0, v10, Landroid/view/SurfaceView;->mSubLayer:I

    iget v15, v10, Landroid/view/SurfaceView;->mRequestedSubLayer:I

    if-eq v0, v15, :cond_157

    const/4 v0, 0x1

    goto :goto_158

    :cond_157
    const/4 v0, 0x0

    :goto_158
    move v15, v0

    .line 1178
    .local v15, "relativeZChanged":Z
    iget v0, v10, Landroid/view/SurfaceView;->mSurfaceLifecycleStrategy:I

    move-object/from16 v22, v11

    iget v11, v10, Landroid/view/SurfaceView;->mRequestedSurfaceLifecycleStrategy:I

    if-eq v0, v11, :cond_163

    const/4 v0, 0x1

    goto :goto_164

    :cond_163
    const/4 v0, 0x0

    :goto_164
    move v11, v0

    .line 1180
    .local v11, "surfaceLifecycleStrategyChanged":Z
    iget v0, v10, Landroid/view/SurfaceView;->mHdrHeadroom:F

    move-object/from16 v23, v12

    iget v12, v10, Landroid/view/SurfaceView;->mRequestedHdrHeadroom:F

    cmpl-float v0, v0, v12

    if-eqz v0, :cond_171

    const/4 v0, 0x1

    goto :goto_172

    :cond_171
    const/4 v0, 0x0

    :goto_172
    move v12, v0

    .line 1182
    .local v12, "hdrHeadroomChanged":Z
    if-nez v1, :cond_1ae

    if-nez v4, :cond_1ae

    move-object/from16 v24, v9

    move/from16 v9, v16

    .end local v16    # "sizeChanged":Z
    .local v9, "sizeChanged":Z
    .local v24, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    if-nez v9, :cond_1b2

    if-nez v3, :cond_1b2

    if-nez v2, :cond_1b2

    if-nez v18, :cond_1b2

    if-nez v19, :cond_1b2

    if-nez v20, :cond_1b2

    if-nez v8, :cond_1b2

    if-nez v15, :cond_1b2

    iget-boolean v0, v10, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    if-eqz v0, :cond_1b2

    if-nez v11, :cond_1b2

    if-eqz v12, :cond_194

    goto :goto_1b2

    :cond_194
    move/from16 v30, v2

    move/from16 v33, v4

    move/from16 v27, v5

    move/from16 v17, v8

    move/from16 v26, v11

    move/from16 v16, v12

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v25, v24

    move/from16 v24, v3

    move v14, v6

    move v11, v7

    move v15, v9

    move v7, v1

    goto/16 :goto_6da

    .end local v24    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .local v9, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v16    # "sizeChanged":Z
    :cond_1ae
    move-object/from16 v24, v9

    move/from16 v9, v16

    .line 1187
    .end local v16    # "sizeChanged":Z
    .local v9, "sizeChanged":Z
    .restart local v24    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    :cond_1b2
    :goto_1b2
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z

    if-eqz v0, :cond_261

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v12

    .end local v12    # "hdrHeadroomChanged":Z
    .local v16, "hdrHeadroomChanged":Z
    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, " Changes: creating="

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, " format="

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, " size="

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, " visible="

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v25, v4

    .end local v4    # "formatChanged":Z
    .local v25, "formatChanged":Z
    const-string v4, " alpha="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " hint="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " left="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v10, Landroid/view/SurfaceView;->mWindowSpaceLeft:I

    iget-object v12, v10, Landroid/view/SurfaceView;->mLocation:[I

    const/16 v21, 0x0

    aget v12, v12, v21

    if-eq v4, v12, :cond_21d

    const/4 v4, 0x1

    goto :goto_21e

    :cond_21d
    const/4 v4, 0x0

    :goto_21e
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " top="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v10, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    iget-object v12, v10, Landroid/view/SurfaceView;->mLocation:[I

    const/16 v17, 0x1

    aget v12, v12, v17

    if-eq v4, v12, :cond_234

    const/4 v4, 0x1

    goto :goto_235

    :cond_234
    const/4 v4, 0x0

    :goto_235
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " z="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " attached="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v4, v10, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " lifecycleStrategy="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_265

    .end local v16    # "hdrHeadroomChanged":Z
    .end local v25    # "formatChanged":Z
    .restart local v4    # "formatChanged":Z
    .restart local v12    # "hdrHeadroomChanged":Z
    :cond_261
    move/from16 v25, v4

    move/from16 v16, v12

    .line 1200
    .end local v4    # "formatChanged":Z
    .end local v12    # "hdrHeadroomChanged":Z
    .restart local v16    # "hdrHeadroomChanged":Z
    .restart local v25    # "formatChanged":Z
    :goto_265
    :try_start_265
    iget-boolean v0, v10, Landroid/view/SurfaceView;->mRequestedVisible:Z

    iput-boolean v0, v10, Landroid/view/SurfaceView;->mVisible:Z

    .line 1201
    iget-object v0, v10, Landroid/view/SurfaceView;->mLocation:[I

    const/4 v4, 0x0

    aget v0, v0, v4

    iput v0, v10, Landroid/view/SurfaceView;->mWindowSpaceLeft:I

    .line 1202
    iget-object v0, v10, Landroid/view/SurfaceView;->mLocation:[I

    const/16 v17, 0x1

    aget v0, v0, v17

    iput v0, v10, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    .line 1203
    iput v7, v10, Landroid/view/SurfaceView;->mSurfaceWidth:I

    .line 1204
    iput v6, v10, Landroid/view/SurfaceView;->mSurfaceHeight:I

    .line 1205
    iget v0, v10, Landroid/view/SurfaceView;->mRequestedFormat:I

    iput v0, v10, Landroid/view/SurfaceView;->mFormat:I

    .line 1206
    iput v5, v10, Landroid/view/SurfaceView;->mAlpha:F

    .line 1207
    iget-boolean v0, v10, Landroid/view/SurfaceView;->mWindowVisibility:Z

    iput-boolean v0, v10, Landroid/view/SurfaceView;->mLastWindowVisibility:Z

    .line 1208
    invoke-virtual {v14}, Landroid/view/ViewRootImpl;->getBufferTransformHint()I

    move-result v0

    iput v0, v10, Landroid/view/SurfaceView;->mTransformHint:I

    .line 1209
    iget v0, v10, Landroid/view/SurfaceView;->mRequestedSubLayer:I

    iput v0, v10, Landroid/view/SurfaceView;->mSubLayer:I

    .line 1211
    iget v0, v10, Landroid/view/SurfaceView;->mSurfaceLifecycleStrategy:I

    move v12, v0

    .line 1212
    .local v12, "previousSurfaceLifecycleStrategy":I
    iget v0, v10, Landroid/view/SurfaceView;->mRequestedSurfaceLifecycleStrategy:I

    iput v0, v10, Landroid/view/SurfaceView;->mSurfaceLifecycleStrategy:I

    .line 1213
    iget v0, v10, Landroid/view/SurfaceView;->mRequestedHdrHeadroom:F

    iput v0, v10, Landroid/view/SurfaceView;->mHdrHeadroom:F

    .line 1215
    iget-object v0, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v4, v10, Landroid/view/SurfaceView;->mWindowSpaceLeft:I

    iput v4, v0, Landroid/graphics/Rect;->left:I

    .line 1216
    iget-object v0, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v4, v10, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    iput v4, v0, Landroid/graphics/Rect;->top:I

    .line 1217
    iget-object v0, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v4, v10, Landroid/view/SurfaceView;->mWindowSpaceLeft:I

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v26

    add-int v4, v4, v26

    iput v4, v0, Landroid/graphics/Rect;->right:I

    .line 1218
    iget-object v0, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v4, v10, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v26

    add-int v4, v4, v26

    iput v4, v0, Landroid/graphics/Rect;->bottom:I
    :try_end_2bf
    .catch Ljava/lang/Exception; {:try_start_265 .. :try_end_2bf} :catch_666

    .line 1219
    if-eqz v24, :cond_305

    .line 1220
    :try_start_2c1
    iget-object v0, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;
    :try_end_2c3
    .catch Ljava/lang/Exception; {:try_start_2c1 .. :try_end_2c3} :catch_2e6

    move-object/from16 v4, v24

    .end local v24    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .local v4, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    :try_start_2c5
    invoke-virtual {v4, v0}, Landroid/content/res/CompatibilityInfo$Translator;->translateRectInAppWindowToScreen(Landroid/graphics/Rect;)V
    :try_end_2c8
    .catch Ljava/lang/Exception; {:try_start_2c5 .. :try_end_2c8} :catch_2c9

    goto :goto_307

    .line 1324
    .end local v12    # "previousSurfaceLifecycleStrategy":I
    :catch_2c9
    move-exception v0

    move/from16 v30, v2

    move/from16 v24, v3

    move/from16 v27, v5

    move/from16 v17, v8

    move/from16 v26, v11

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v8, v23

    move/from16 v33, v25

    move-object/from16 v25, v4

    move v14, v6

    move v11, v7

    move v15, v9

    move-object/from16 v9, v22

    move v7, v1

    goto/16 :goto_681

    .end local v4    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v24    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    :catch_2e6
    move-exception v0

    move-object/from16 v4, v24

    move/from16 v30, v2

    move/from16 v24, v3

    move/from16 v27, v5

    move/from16 v17, v8

    move/from16 v26, v11

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v8, v23

    move/from16 v33, v25

    move-object/from16 v25, v4

    move v14, v6

    move v11, v7

    move v15, v9

    move-object/from16 v9, v22

    move v7, v1

    .end local v24    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v4    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    goto/16 :goto_681

    .line 1219
    .end local v4    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v12    # "previousSurfaceLifecycleStrategy":I
    .restart local v24    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    :cond_305
    move-object/from16 v4, v24

    .line 1223
    .end local v24    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v4    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    :goto_307
    :try_start_307
    iget-object v0, v14, Landroid/view/ViewRootImpl;->mWindowAttributes:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, v0, Landroid/view/WindowManager$LayoutParams;->surfaceInsets:Landroid/graphics/Rect;

    move-object/from16 v24, v0

    .line 1224
    .local v24, "surfaceInsets":Landroid/graphics/Rect;
    iget-object v0, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;
    :try_end_30f
    .catch Ljava/lang/Exception; {:try_start_307 .. :try_end_30f} :catch_64a

    move/from16 v26, v11

    move-object/from16 v11, v24

    move/from16 v24, v3

    .end local v3    # "visibleChanged":Z
    .local v11, "surfaceInsets":Landroid/graphics/Rect;
    .local v24, "visibleChanged":Z
    .local v26, "surfaceLifecycleStrategyChanged":Z
    :try_start_315
    iget v3, v11, Landroid/graphics/Rect;->left:I
    :try_end_317
    .catch Ljava/lang/Exception; {:try_start_315 .. :try_end_317} :catch_632

    move/from16 v27, v5

    .end local v5    # "alpha":F
    .local v27, "alpha":F
    :try_start_319
    iget v5, v11, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0, v3, v5}, Landroid/graphics/Rect;->offset(II)V

    .line 1227
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V
    :try_end_323
    .catch Ljava/lang/Exception; {:try_start_319 .. :try_end_323} :catch_61b

    move-object v5, v0

    .line 1228
    .local v5, "surfaceUpdateTransaction":Landroid/view/SurfaceControl$Transaction;
    if-eqz v1, :cond_365

    .line 1229
    :try_start_326
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->updateOpaqueFlag()V

    .line 1230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SurfaceView["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v14}, Landroid/view/ViewRootImpl;->getTitle()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "]"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1231
    .local v0, "name":Ljava/lang/String;
    invoke-direct {v10, v14, v0, v5}, Landroid/view/SurfaceView;->createBlastSurfaceControls(Landroid/view/ViewRootImpl;Ljava/lang/String;Landroid/view/SurfaceControl$Transaction;)V
    :try_end_34d
    .catch Ljava/lang/Exception; {:try_start_326 .. :try_end_34d} :catch_34e

    .end local v0    # "name":Ljava/lang/String;
    goto :goto_36a

    .line 1324
    .end local v5    # "surfaceUpdateTransaction":Landroid/view/SurfaceControl$Transaction;
    .end local v11    # "surfaceInsets":Landroid/graphics/Rect;
    .end local v12    # "previousSurfaceLifecycleStrategy":I
    :catch_34e
    move-exception v0

    move/from16 v30, v2

    move v11, v7

    move/from16 v17, v8

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v8, v23

    move/from16 v33, v25

    move v7, v1

    move-object/from16 v25, v4

    move v14, v6

    move v15, v9

    move-object/from16 v9, v22

    goto/16 :goto_681

    .line 1232
    .restart local v5    # "surfaceUpdateTransaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v11    # "surfaceInsets":Landroid/graphics/Rect;
    .restart local v12    # "previousSurfaceLifecycleStrategy":I
    :cond_365
    :try_start_365
    iget-object v0, v10, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;
    :try_end_367
    .catch Ljava/lang/Exception; {:try_start_365 .. :try_end_367} :catch_61b

    if-nez v0, :cond_36a

    .line 1233
    return-void

    .line 1232
    :cond_36a
    :goto_36a
    nop

    .line 1236
    if-nez v9, :cond_380

    if-nez v1, :cond_380

    if-nez v8, :cond_380

    :try_start_371
    iget-boolean v0, v10, Landroid/view/SurfaceView;->mVisible:Z

    if-eqz v0, :cond_379

    iget-boolean v0, v10, Landroid/view/SurfaceView;->mDrawFinished:Z

    if-eqz v0, :cond_380

    :cond_379
    if-nez v2, :cond_380

    if-eqz v15, :cond_37e

    goto :goto_380

    :cond_37e
    const/4 v0, 0x0

    goto :goto_382

    :cond_380
    :goto_380
    move/from16 v0, v17

    :goto_382
    move/from16 v28, v0

    .line 1238
    .local v28, "redrawNeeded":Z
    if-eqz v28, :cond_395

    invoke-virtual {v14}, Landroid/view/ViewRootImpl;->wasRelayoutRequested()Z

    move-result v0

    if-eqz v0, :cond_395

    .line 1239
    invoke-virtual {v14}, Landroid/view/ViewRootImpl;->isInWMSRequestedSync()Z

    move-result v0
    :try_end_390
    .catch Ljava/lang/Exception; {:try_start_371 .. :try_end_390} :catch_34e

    if-eqz v0, :cond_395

    move/from16 v0, v17

    goto :goto_396

    :cond_395
    const/4 v0, 0x0

    :goto_396
    move/from16 v29, v0

    .line 1240
    .local v29, "shouldSyncBuffer":Z
    const/4 v0, 0x0

    .line 1241
    .local v0, "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    if-eqz v29, :cond_407

    .line 1242
    :try_start_39b
    new-instance v3, Landroid/view/SurfaceView$SyncBufferTransactionCallback;

    move-object/from16 v30, v0

    .end local v0    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .local v30, "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    const/4 v0, 0x0

    invoke-direct {v3, v0}, Landroid/view/SurfaceView$SyncBufferTransactionCallback;-><init>(Landroid/view/SurfaceView$SyncBufferTransactionCallback-IA;)V

    move-object v0, v3

    .line 1243
    .end local v30    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v0    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    iget-object v3, v10, Landroid/view/SurfaceView;->mBlastBufferQueue:Landroid/graphics/BLASTBufferQueue;

    .line 1245
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3a9
    .catch Ljava/lang/Exception; {:try_start_39b .. :try_end_3a9} :catch_3eb

    move/from16 v31, v1

    .end local v1    # "creating":Z
    .local v31, "creating":Z
    :try_start_3ab
    new-instance v1, Landroid/view/SurfaceView$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Landroid/view/SurfaceView$$ExternalSyntheticLambda4;-><init>(Landroid/view/SurfaceView$SyncBufferTransactionCallback;)V
    :try_end_3b0
    .catch Ljava/lang/Exception; {:try_start_3ab .. :try_end_3b0} :catch_3d1

    .line 1243
    move/from16 v32, v2

    const/4 v2, 0x0

    .end local v2    # "alphaChanged":Z
    .local v32, "alphaChanged":Z
    :try_start_3b3
    invoke-virtual {v3, v2, v1}, Landroid/graphics/BLASTBufferQueue;->syncNextTransaction(ZLjava/util/function/Consumer;)Z
    :try_end_3b6
    .catch Ljava/lang/Exception; {:try_start_3b3 .. :try_end_3b6} :catch_3b9

    move-object v3, v0

    goto/16 :goto_40f

    .line 1324
    .end local v0    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .end local v5    # "surfaceUpdateTransaction":Landroid/view/SurfaceControl$Transaction;
    .end local v11    # "surfaceInsets":Landroid/graphics/Rect;
    .end local v12    # "previousSurfaceLifecycleStrategy":I
    .end local v28    # "redrawNeeded":Z
    .end local v29    # "shouldSyncBuffer":Z
    :catch_3b9
    move-exception v0

    move v11, v7

    move/from16 v17, v8

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v8, v23

    move/from16 v33, v25

    move/from16 v7, v31

    move/from16 v30, v32

    move-object/from16 v25, v4

    move v14, v6

    move v15, v9

    move-object/from16 v9, v22

    goto/16 :goto_681

    .end local v32    # "alphaChanged":Z
    .restart local v2    # "alphaChanged":Z
    :catch_3d1
    move-exception v0

    move/from16 v32, v2

    move v11, v7

    move/from16 v17, v8

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v8, v23

    move/from16 v33, v25

    move/from16 v7, v31

    move/from16 v30, v32

    move-object/from16 v25, v4

    move v14, v6

    move v15, v9

    move-object/from16 v9, v22

    .end local v2    # "alphaChanged":Z
    .restart local v32    # "alphaChanged":Z
    goto/16 :goto_681

    .end local v31    # "creating":Z
    .end local v32    # "alphaChanged":Z
    .restart local v1    # "creating":Z
    .restart local v2    # "alphaChanged":Z
    :catch_3eb
    move-exception v0

    move/from16 v31, v1

    move/from16 v32, v2

    move v11, v7

    move/from16 v17, v8

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v8, v23

    move/from16 v33, v25

    move/from16 v7, v31

    move/from16 v30, v32

    move-object/from16 v25, v4

    move v14, v6

    move v15, v9

    move-object/from16 v9, v22

    .end local v1    # "creating":Z
    .end local v2    # "alphaChanged":Z
    .restart local v31    # "creating":Z
    .restart local v32    # "alphaChanged":Z
    goto/16 :goto_681

    .line 1241
    .end local v31    # "creating":Z
    .end local v32    # "alphaChanged":Z
    .restart local v0    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v1    # "creating":Z
    .restart local v2    # "alphaChanged":Z
    .restart local v5    # "surfaceUpdateTransaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v11    # "surfaceInsets":Landroid/graphics/Rect;
    .restart local v12    # "previousSurfaceLifecycleStrategy":I
    .restart local v28    # "redrawNeeded":Z
    .restart local v29    # "shouldSyncBuffer":Z
    :cond_407
    move-object/from16 v30, v0

    move/from16 v31, v1

    move/from16 v32, v2

    .end local v0    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .end local v1    # "creating":Z
    .end local v2    # "alphaChanged":Z
    .restart local v30    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v31    # "creating":Z
    .restart local v32    # "alphaChanged":Z
    move-object/from16 v3, v30

    .line 1248
    .end local v30    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .local v3, "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    :goto_40f
    move/from16 v2, v31

    .end local v31    # "creating":Z
    .local v2, "creating":Z
    move-object/from16 v1, p0

    move/from16 v30, v32

    .end local v2    # "creating":Z
    .end local v32    # "alphaChanged":Z
    .local v30, "alphaChanged":Z
    .restart local v31    # "creating":Z
    move-object v2, v14

    move-object/from16 v32, v11

    move-object v11, v3

    .end local v3    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .local v11, "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .local v32, "surfaceInsets":Landroid/graphics/Rect;
    move-object v3, v4

    move/from16 v33, v25

    move-object/from16 v25, v4

    .end local v4    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .local v25, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .local v33, "formatChanged":Z
    move/from16 v4, v31

    move-object/from16 v34, v5

    .end local v5    # "surfaceUpdateTransaction":Landroid/view/SurfaceControl$Transaction;
    .local v34, "surfaceUpdateTransaction":Landroid/view/SurfaceControl$Transaction;
    move v5, v9

    move-object/from16 v35, v14

    move v14, v6

    .end local v6    # "myHeight":I
    .local v14, "myHeight":I
    .local v35, "viewRoot":Landroid/view/ViewRootImpl;
    move v6, v8

    move-object/from16 v36, v11

    move v11, v7

    .end local v7    # "myWidth":I
    .local v11, "myWidth":I
    .local v36, "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    move v7, v15

    move/from16 v0, v17

    move/from16 v17, v8

    .end local v8    # "hintChanged":Z
    .local v17, "hintChanged":Z
    move/from16 v8, v16

    move/from16 v37, v15

    move v15, v9

    .end local v9    # "sizeChanged":Z
    .local v15, "sizeChanged":Z
    .local v37, "relativeZChanged":Z
    move-object/from16 v9, v34

    :try_start_436
    invoke-direct/range {v1 .. v9}, Landroid/view/SurfaceView;->performSurfaceTransaction(Landroid/view/ViewRootImpl;Landroid/content/res/CompatibilityInfo$Translator;ZZZZZLandroid/view/SurfaceControl$Transaction;)Z

    move-result v1
    :try_end_43a
    .catch Ljava/lang/Exception; {:try_start_436 .. :try_end_43a} :catch_612

    .line 1253
    .local v1, "realSizeChanged":Z
    const/4 v2, 0x0

    .line 1255
    .local v2, "callbacks":[Landroid/view/SurfaceHolder$Callback;
    move/from16 v3, v31

    .line 1256
    .local v3, "surfaceChanged":Z
    :try_start_43d
    iget v4, v10, Landroid/view/SurfaceView;->mSurfaceLifecycleStrategy:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_444

    move v8, v0

    goto :goto_445

    :cond_444
    const/4 v8, 0x0

    :goto_445
    move v4, v8

    .line 1258
    .local v4, "respectVisibility":Z
    if-ne v12, v5, :cond_44a

    move v8, v0

    goto :goto_44b

    :cond_44a
    const/4 v8, 0x0

    :goto_44b
    move v5, v8

    .line 1261
    .local v5, "previouslyDidNotRespectVisibility":Z
    if-eqz v4, :cond_452

    if-eqz v5, :cond_452

    move v8, v0

    goto :goto_453

    :cond_452
    const/4 v8, 0x0

    :goto_453
    move v6, v8

    .line 1263
    .local v6, "lifecycleNewlyRespectsVisibility":Z
    iget-boolean v7, v10, Landroid/view/SurfaceView;->mSurfaceCreated:Z
    :try_end_456
    .catchall {:try_start_43d .. :try_end_456} :catchall_5f3

    if-eqz v7, :cond_47e

    .line 1264
    if-nez v3, :cond_46a

    if-nez v4, :cond_460

    :try_start_45c
    iget-boolean v7, v10, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    if-eqz v7, :cond_46a

    :cond_460
    if-eqz v4, :cond_47e

    iget-boolean v7, v10, Landroid/view/SurfaceView;->mVisible:Z

    if-nez v7, :cond_47e

    if-nez v24, :cond_46a

    if-eqz v6, :cond_47e

    .line 1267
    :cond_46a
    const/4 v7, 0x0

    iput-boolean v7, v10, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    .line 1268
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->notifySurfaceDestroyed()V
    :try_end_470
    .catchall {:try_start_45c .. :try_end_470} :catchall_471

    goto :goto_47e

    .line 1319
    .end local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .end local v3    # "surfaceChanged":Z
    .end local v4    # "respectVisibility":Z
    .end local v5    # "previouslyDidNotRespectVisibility":Z
    .end local v6    # "lifecycleNewlyRespectsVisibility":Z
    :catchall_471
    move-exception v0

    move-object/from16 v9, v22

    move-object/from16 v8, v23

    move/from16 v7, v31

    move/from16 v22, v1

    move-object/from16 v1, v36

    goto/16 :goto_5fe

    .line 1272
    .restart local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .restart local v3    # "surfaceChanged":Z
    .restart local v4    # "respectVisibility":Z
    .restart local v5    # "previouslyDidNotRespectVisibility":Z
    .restart local v6    # "lifecycleNewlyRespectsVisibility":Z
    :cond_47e
    :goto_47e
    move/from16 v7, v31

    .end local v31    # "creating":Z
    .local v7, "creating":Z
    :try_start_480
    invoke-direct {v10, v7, v15}, Landroid/view/SurfaceView;->copySurface(ZZ)V

    .line 1274
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->surfaceShouldExist()Z

    move-result v8

    if-eqz v8, :cond_5ce

    iget-object v8, v10, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v8}, Landroid/view/Surface;->isValid()Z

    move-result v8

    if-eqz v8, :cond_5ce

    .line 1275
    iget-boolean v8, v10, Landroid/view/SurfaceView;->mSurfaceCreated:Z
    :try_end_493
    .catchall {:try_start_480 .. :try_end_493} :catchall_5e9

    if-nez v8, :cond_4f5

    if-nez v3, :cond_49b

    if-eqz v4, :cond_4f5

    if-eqz v24, :cond_4f5

    .line 1277
    :cond_49b
    :try_start_49b
    iput-boolean v0, v10, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    .line 1278
    iput-boolean v0, v10, Landroid/view/SurfaceView;->mIsCreating:Z

    .line 1279
    sget-boolean v8, Landroid/view/SurfaceView;->DEBUG:Z

    if-eqz v8, :cond_4bd

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " visibleChanged -- surfaceCreated"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v13, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1281
    :cond_4bd
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->getSurfaceCallbacks()[Landroid/view/SurfaceHolder$Callback;

    move-result-object v8

    move-object v2, v8

    .line 1282
    array-length v8, v2

    const/4 v9, 0x0

    :goto_4c4
    if-ge v9, v8, :cond_4d9

    aget-object v31, v2, v9

    move-object/from16 v38, v31

    .line 1283
    .local v38, "c":Landroid/view/SurfaceHolder$Callback;
    iget-object v0, v10, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    move-object/from16 v39, v2

    move-object/from16 v2, v38

    .end local v38    # "c":Landroid/view/SurfaceHolder$Callback;
    .local v2, "c":Landroid/view/SurfaceHolder$Callback;
    .local v39, "callbacks":[Landroid/view/SurfaceHolder$Callback;
    invoke-interface {v2, v0}, Landroid/view/SurfaceHolder$Callback;->surfaceCreated(Landroid/view/SurfaceHolder;)V

    .line 1282
    .end local v2    # "c":Landroid/view/SurfaceHolder$Callback;
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, v39

    const/4 v0, 0x1

    goto :goto_4c4

    .line 1286
    .end local v39    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .local v2, "callbacks":[Landroid/view/SurfaceHolder$Callback;
    :cond_4d9
    move-object/from16 v39, v2

    .end local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .restart local v39    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    iget-boolean v0, v10, Landroid/view/SurfaceView;->isUseResolutiontuner:Z

    if-eqz v0, :cond_4e7

    .line 1287
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/view/ViewRootImpl;->setSurfaceViewCreated(Z)V
    :try_end_4e7
    .catchall {:try_start_49b .. :try_end_4e7} :catchall_4ea

    .line 1291
    :cond_4e7
    move-object/from16 v2, v39

    goto :goto_4f5

    .line 1319
    .end local v3    # "surfaceChanged":Z
    .end local v4    # "respectVisibility":Z
    .end local v5    # "previouslyDidNotRespectVisibility":Z
    .end local v6    # "lifecycleNewlyRespectsVisibility":Z
    .end local v39    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    :catchall_4ea
    move-exception v0

    move-object/from16 v9, v22

    move-object/from16 v8, v23

    move/from16 v22, v1

    move-object/from16 v1, v36

    goto/16 :goto_5fe

    .line 1291
    .restart local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .restart local v3    # "surfaceChanged":Z
    .restart local v4    # "respectVisibility":Z
    .restart local v5    # "previouslyDidNotRespectVisibility":Z
    .restart local v6    # "lifecycleNewlyRespectsVisibility":Z
    :cond_4f5
    :goto_4f5
    if-nez v7, :cond_50e

    if-nez v33, :cond_50e

    if-nez v15, :cond_50e

    if-nez v17, :cond_50e

    if-eqz v4, :cond_501

    if-nez v24, :cond_50e

    :cond_501
    if-eqz v1, :cond_504

    goto :goto_50e

    :cond_504
    move/from16 v39, v3

    move-object/from16 v9, v22

    move-object/from16 v8, v23

    move/from16 v22, v1

    goto/16 :goto_58e

    .line 1293
    :cond_50e
    :goto_50e
    :try_start_50e
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z
    :try_end_510
    .catchall {:try_start_50e .. :try_end_510} :catchall_5e9

    if-eqz v0, :cond_550

    :try_start_512
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " surfaceChanged -- format="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v8, v10, Landroid/view/SurfaceView;->mFormat:I

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_52b
    .catchall {:try_start_512 .. :try_end_52b} :catchall_4ea

    move-object/from16 v8, v23

    :try_start_52d
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_535
    .catchall {:try_start_52d .. :try_end_535} :catchall_547

    move-object/from16 v9, v22

    :try_start_537
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_554

    .line 1319
    .end local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .end local v3    # "surfaceChanged":Z
    .end local v4    # "respectVisibility":Z
    .end local v5    # "previouslyDidNotRespectVisibility":Z
    .end local v6    # "lifecycleNewlyRespectsVisibility":Z
    :catchall_547
    move-exception v0

    move-object/from16 v9, v22

    move/from16 v22, v1

    move-object/from16 v1, v36

    goto/16 :goto_5fe

    .line 1293
    .restart local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .restart local v3    # "surfaceChanged":Z
    .restart local v4    # "respectVisibility":Z
    .restart local v5    # "previouslyDidNotRespectVisibility":Z
    .restart local v6    # "lifecycleNewlyRespectsVisibility":Z
    :cond_550
    move-object/from16 v9, v22

    move-object/from16 v8, v23

    .line 1296
    :goto_554
    if-nez v2, :cond_563

    .line 1297
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->getSurfaceCallbacks()[Landroid/view/SurfaceHolder$Callback;

    move-result-object v0
    :try_end_55a
    .catchall {:try_start_537 .. :try_end_55a} :catchall_55c

    move-object v2, v0

    .end local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .local v0, "callbacks":[Landroid/view/SurfaceHolder$Callback;
    goto :goto_563

    .line 1319
    .end local v0    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .end local v3    # "surfaceChanged":Z
    .end local v4    # "respectVisibility":Z
    .end local v5    # "previouslyDidNotRespectVisibility":Z
    .end local v6    # "lifecycleNewlyRespectsVisibility":Z
    :catchall_55c
    move-exception v0

    move/from16 v22, v1

    move-object/from16 v1, v36

    goto/16 :goto_5fe

    .line 1299
    .restart local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .restart local v3    # "surfaceChanged":Z
    .restart local v4    # "respectVisibility":Z
    .restart local v5    # "previouslyDidNotRespectVisibility":Z
    .restart local v6    # "lifecycleNewlyRespectsVisibility":Z
    :cond_563
    :goto_563
    :try_start_563
    array-length v0, v2
    :try_end_564
    .catchall {:try_start_563 .. :try_end_564} :catchall_5cc

    move/from16 v22, v1

    const/4 v1, 0x0

    .end local v1    # "realSizeChanged":Z
    .local v22, "realSizeChanged":Z
    :goto_567
    if-ge v1, v0, :cond_58a

    :try_start_569
    aget-object v23, v2, v1

    move-object/from16 v31, v23

    .line 1300
    .local v31, "c":Landroid/view/SurfaceHolder$Callback;
    move/from16 v23, v0

    iget-object v0, v10, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    move-object/from16 v38, v2

    .end local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .local v38, "callbacks":[Landroid/view/SurfaceHolder$Callback;
    iget v2, v10, Landroid/view/SurfaceView;->mFormat:I

    move/from16 v39, v3

    move-object/from16 v3, v31

    .end local v31    # "c":Landroid/view/SurfaceHolder$Callback;
    .local v3, "c":Landroid/view/SurfaceHolder$Callback;
    .local v39, "surfaceChanged":Z
    invoke-interface {v3, v0, v2, v11, v14}, Landroid/view/SurfaceHolder$Callback;->surfaceChanged(Landroid/view/SurfaceHolder;III)V
    :try_end_57c
    .catchall {:try_start_569 .. :try_end_57c} :catchall_585

    .line 1299
    .end local v3    # "c":Landroid/view/SurfaceHolder$Callback;
    add-int/lit8 v1, v1, 0x1

    move/from16 v0, v23

    move-object/from16 v2, v38

    move/from16 v3, v39

    goto :goto_567

    .line 1319
    .end local v4    # "respectVisibility":Z
    .end local v5    # "previouslyDidNotRespectVisibility":Z
    .end local v6    # "lifecycleNewlyRespectsVisibility":Z
    .end local v38    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .end local v39    # "surfaceChanged":Z
    :catchall_585
    move-exception v0

    move-object/from16 v1, v36

    goto/16 :goto_5fe

    .line 1299
    .restart local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .local v3, "surfaceChanged":Z
    .restart local v4    # "respectVisibility":Z
    .restart local v5    # "previouslyDidNotRespectVisibility":Z
    .restart local v6    # "lifecycleNewlyRespectsVisibility":Z
    :cond_58a
    move-object/from16 v38, v2

    move/from16 v39, v3

    .line 1303
    .end local v3    # "surfaceChanged":Z
    .restart local v39    # "surfaceChanged":Z
    :goto_58e
    if-eqz v28, :cond_5c9

    .line 1304
    :try_start_590
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z
    :try_end_592
    .catchall {:try_start_590 .. :try_end_592} :catchall_5c5

    if-eqz v0, :cond_5ae

    .line 1305
    :try_start_594
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " surfaceRedrawNeeded"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1307
    :cond_5ae
    if-nez v2, :cond_5b5

    .line 1308
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->getSurfaceCallbacks()[Landroid/view/SurfaceHolder$Callback;

    move-result-object v0
    :try_end_5b4
    .catchall {:try_start_594 .. :try_end_5b4} :catchall_585

    move-object v2, v0

    .line 1311
    :cond_5b5
    if-eqz v29, :cond_5bd

    .line 1312
    move-object/from16 v1, v36

    .end local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .local v1, "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    :try_start_5b9
    invoke-direct {v10, v2, v1}, Landroid/view/SurfaceView;->handleSyncBufferCallback([Landroid/view/SurfaceHolder$Callback;Landroid/view/SurfaceView$SyncBufferTransactionCallback;)V

    goto :goto_5d8

    .line 1314
    .end local v1    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    :cond_5bd
    move-object/from16 v1, v36

    .end local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v1    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    invoke-direct {v10, v2}, Landroid/view/SurfaceView;->handleSyncNoBuffer([Landroid/view/SurfaceHolder$Callback;)V
    :try_end_5c2
    .catchall {:try_start_5b9 .. :try_end_5c2} :catchall_5c3

    goto :goto_5d8

    .line 1319
    .end local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .end local v4    # "respectVisibility":Z
    .end local v5    # "previouslyDidNotRespectVisibility":Z
    .end local v6    # "lifecycleNewlyRespectsVisibility":Z
    .end local v39    # "surfaceChanged":Z
    :catchall_5c3
    move-exception v0

    goto :goto_5fe

    .end local v1    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    :catchall_5c5
    move-exception v0

    move-object/from16 v1, v36

    .end local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v1    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    goto :goto_5fe

    .line 1303
    .end local v1    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .restart local v4    # "respectVisibility":Z
    .restart local v5    # "previouslyDidNotRespectVisibility":Z
    .restart local v6    # "lifecycleNewlyRespectsVisibility":Z
    .restart local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v39    # "surfaceChanged":Z
    :cond_5c9
    move-object/from16 v1, v36

    .end local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v1    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    goto :goto_5d8

    .line 1319
    .end local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .end local v4    # "respectVisibility":Z
    .end local v5    # "previouslyDidNotRespectVisibility":Z
    .end local v6    # "lifecycleNewlyRespectsVisibility":Z
    .end local v22    # "realSizeChanged":Z
    .end local v39    # "surfaceChanged":Z
    .local v1, "realSizeChanged":Z
    .restart local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    :catchall_5cc
    move-exception v0

    goto :goto_5ee

    .line 1274
    .restart local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .restart local v3    # "surfaceChanged":Z
    .restart local v4    # "respectVisibility":Z
    .restart local v5    # "previouslyDidNotRespectVisibility":Z
    .restart local v6    # "lifecycleNewlyRespectsVisibility":Z
    :cond_5ce
    move/from16 v39, v3

    move-object/from16 v9, v22

    move-object/from16 v8, v23

    move/from16 v22, v1

    move-object/from16 v1, v36

    .line 1319
    .end local v2    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .end local v3    # "surfaceChanged":Z
    .end local v4    # "respectVisibility":Z
    .end local v5    # "previouslyDidNotRespectVisibility":Z
    .end local v6    # "lifecycleNewlyRespectsVisibility":Z
    .end local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .local v1, "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v22    # "realSizeChanged":Z
    :goto_5d8
    const/4 v2, 0x0

    :try_start_5d9
    iput-boolean v2, v10, Landroid/view/SurfaceView;->mIsCreating:Z

    .line 1320
    iget-object v0, v10, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_5e7

    iget-boolean v0, v10, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    if-nez v0, :cond_5e7

    .line 1321
    const/4 v2, 0x0

    invoke-direct {v10, v2}, Landroid/view/SurfaceView;->releaseSurfaces(Z)V

    .line 1326
    .end local v1    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .end local v12    # "previousSurfaceLifecycleStrategy":I
    .end local v22    # "realSizeChanged":Z
    .end local v28    # "redrawNeeded":Z
    .end local v29    # "shouldSyncBuffer":Z
    .end local v32    # "surfaceInsets":Landroid/graphics/Rect;
    .end local v34    # "surfaceUpdateTransaction":Landroid/view/SurfaceControl$Transaction;
    :cond_5e7
    goto/16 :goto_686

    .line 1319
    .local v1, "realSizeChanged":Z
    .restart local v12    # "previousSurfaceLifecycleStrategy":I
    .restart local v28    # "redrawNeeded":Z
    .restart local v29    # "shouldSyncBuffer":Z
    .restart local v32    # "surfaceInsets":Landroid/graphics/Rect;
    .restart local v34    # "surfaceUpdateTransaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    :catchall_5e9
    move-exception v0

    move-object/from16 v9, v22

    move-object/from16 v8, v23

    :goto_5ee
    move/from16 v22, v1

    move-object/from16 v1, v36

    .end local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .local v1, "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v22    # "realSizeChanged":Z
    goto :goto_5fe

    .end local v7    # "creating":Z
    .end local v22    # "realSizeChanged":Z
    .local v1, "realSizeChanged":Z
    .local v31, "creating":Z
    .restart local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    :catchall_5f3
    move-exception v0

    move-object/from16 v9, v22

    move-object/from16 v8, v23

    move/from16 v7, v31

    move/from16 v22, v1

    move-object/from16 v1, v36

    .end local v31    # "creating":Z
    .end local v36    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .local v1, "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .restart local v7    # "creating":Z
    .restart local v22    # "realSizeChanged":Z
    :goto_5fe
    const/4 v2, 0x0

    iput-boolean v2, v10, Landroid/view/SurfaceView;->mIsCreating:Z

    .line 1320
    iget-object v2, v10, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v2, :cond_60d

    iget-boolean v2, v10, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    if-nez v2, :cond_60d

    .line 1321
    const/4 v2, 0x0

    invoke-direct {v10, v2}, Landroid/view/SurfaceView;->releaseSurfaces(Z)V

    .line 1323
    :cond_60d
    nop

    .end local v7    # "creating":Z
    .end local v11    # "myWidth":I
    .end local v14    # "myHeight":I
    .end local v15    # "sizeChanged":Z
    .end local v16    # "hdrHeadroomChanged":Z
    .end local v17    # "hintChanged":Z
    .end local v18    # "windowVisibleChanged":Z
    .end local v19    # "positionChanged":Z
    .end local v20    # "layoutSizeChanged":Z
    .end local v24    # "visibleChanged":Z
    .end local v25    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .end local v26    # "surfaceLifecycleStrategyChanged":Z
    .end local v27    # "alpha":F
    .end local v30    # "alphaChanged":Z
    .end local v33    # "formatChanged":Z
    .end local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .end local v37    # "relativeZChanged":Z
    .end local p0    # "this":Landroid/view/SurfaceView;
    throw v0
    :try_end_60f
    .catch Ljava/lang/Exception; {:try_start_5d9 .. :try_end_60f} :catch_60f

    .line 1324
    .end local v1    # "syncBufferTransactionCallback":Landroid/view/SurfaceView$SyncBufferTransactionCallback;
    .end local v12    # "previousSurfaceLifecycleStrategy":I
    .end local v22    # "realSizeChanged":Z
    .end local v28    # "redrawNeeded":Z
    .end local v29    # "shouldSyncBuffer":Z
    .end local v32    # "surfaceInsets":Landroid/graphics/Rect;
    .end local v34    # "surfaceUpdateTransaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v7    # "creating":Z
    .restart local v11    # "myWidth":I
    .restart local v14    # "myHeight":I
    .restart local v15    # "sizeChanged":Z
    .restart local v16    # "hdrHeadroomChanged":Z
    .restart local v17    # "hintChanged":Z
    .restart local v18    # "windowVisibleChanged":Z
    .restart local v19    # "positionChanged":Z
    .restart local v20    # "layoutSizeChanged":Z
    .restart local v24    # "visibleChanged":Z
    .restart local v25    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v26    # "surfaceLifecycleStrategyChanged":Z
    .restart local v27    # "alpha":F
    .restart local v30    # "alphaChanged":Z
    .restart local v33    # "formatChanged":Z
    .restart local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .restart local v37    # "relativeZChanged":Z
    .restart local p0    # "this":Landroid/view/SurfaceView;
    :catch_60f
    move-exception v0

    goto/16 :goto_681

    .end local v7    # "creating":Z
    .restart local v31    # "creating":Z
    :catch_612
    move-exception v0

    move-object/from16 v9, v22

    move-object/from16 v8, v23

    move/from16 v7, v31

    .end local v31    # "creating":Z
    .restart local v7    # "creating":Z
    goto/16 :goto_681

    .end local v11    # "myWidth":I
    .end local v17    # "hintChanged":Z
    .end local v30    # "alphaChanged":Z
    .end local v33    # "formatChanged":Z
    .end local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .end local v37    # "relativeZChanged":Z
    .local v1, "creating":Z
    .local v2, "alphaChanged":Z
    .local v4, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .local v6, "myHeight":I
    .local v7, "myWidth":I
    .restart local v8    # "hintChanged":Z
    .restart local v9    # "sizeChanged":Z
    .local v14, "viewRoot":Landroid/view/ViewRootImpl;
    .local v15, "relativeZChanged":Z
    .local v25, "formatChanged":Z
    :catch_61b
    move-exception v0

    move/from16 v30, v2

    move v11, v7

    move/from16 v17, v8

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v8, v23

    move/from16 v33, v25

    move v7, v1

    move-object/from16 v25, v4

    move v14, v6

    move v15, v9

    move-object/from16 v9, v22

    .end local v1    # "creating":Z
    .end local v2    # "alphaChanged":Z
    .end local v4    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .end local v6    # "myHeight":I
    .end local v8    # "hintChanged":Z
    .end local v9    # "sizeChanged":Z
    .local v7, "creating":Z
    .restart local v11    # "myWidth":I
    .local v14, "myHeight":I
    .local v15, "sizeChanged":Z
    .restart local v17    # "hintChanged":Z
    .local v25, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v30    # "alphaChanged":Z
    .restart local v33    # "formatChanged":Z
    .restart local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .restart local v37    # "relativeZChanged":Z
    goto/16 :goto_681

    .end local v11    # "myWidth":I
    .end local v17    # "hintChanged":Z
    .end local v27    # "alpha":F
    .end local v30    # "alphaChanged":Z
    .end local v33    # "formatChanged":Z
    .end local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .end local v37    # "relativeZChanged":Z
    .restart local v1    # "creating":Z
    .restart local v2    # "alphaChanged":Z
    .restart local v4    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .local v5, "alpha":F
    .restart local v6    # "myHeight":I
    .local v7, "myWidth":I
    .restart local v8    # "hintChanged":Z
    .restart local v9    # "sizeChanged":Z
    .local v14, "viewRoot":Landroid/view/ViewRootImpl;
    .local v15, "relativeZChanged":Z
    .local v25, "formatChanged":Z
    :catch_632
    move-exception v0

    move/from16 v30, v2

    move/from16 v27, v5

    move v11, v7

    move/from16 v17, v8

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v8, v23

    move/from16 v33, v25

    move v7, v1

    move-object/from16 v25, v4

    move v14, v6

    move v15, v9

    move-object/from16 v9, v22

    .end local v1    # "creating":Z
    .end local v2    # "alphaChanged":Z
    .end local v4    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .end local v5    # "alpha":F
    .end local v6    # "myHeight":I
    .end local v8    # "hintChanged":Z
    .end local v9    # "sizeChanged":Z
    .local v7, "creating":Z
    .restart local v11    # "myWidth":I
    .local v14, "myHeight":I
    .local v15, "sizeChanged":Z
    .restart local v17    # "hintChanged":Z
    .local v25, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v27    # "alpha":F
    .restart local v30    # "alphaChanged":Z
    .restart local v33    # "formatChanged":Z
    .restart local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .restart local v37    # "relativeZChanged":Z
    goto :goto_681

    .end local v17    # "hintChanged":Z
    .end local v24    # "visibleChanged":Z
    .end local v26    # "surfaceLifecycleStrategyChanged":Z
    .end local v27    # "alpha":F
    .end local v30    # "alphaChanged":Z
    .end local v33    # "formatChanged":Z
    .end local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .end local v37    # "relativeZChanged":Z
    .restart local v1    # "creating":Z
    .restart local v2    # "alphaChanged":Z
    .local v3, "visibleChanged":Z
    .restart local v4    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v5    # "alpha":F
    .restart local v6    # "myHeight":I
    .local v7, "myWidth":I
    .restart local v8    # "hintChanged":Z
    .restart local v9    # "sizeChanged":Z
    .local v11, "surfaceLifecycleStrategyChanged":Z
    .local v14, "viewRoot":Landroid/view/ViewRootImpl;
    .local v15, "relativeZChanged":Z
    .local v25, "formatChanged":Z
    :catch_64a
    move-exception v0

    move/from16 v30, v2

    move/from16 v24, v3

    move/from16 v27, v5

    move/from16 v17, v8

    move/from16 v26, v11

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v8, v23

    move/from16 v33, v25

    move-object/from16 v25, v4

    move v14, v6

    move v11, v7

    move v15, v9

    move-object/from16 v9, v22

    move v7, v1

    .end local v1    # "creating":Z
    .end local v2    # "alphaChanged":Z
    .end local v3    # "visibleChanged":Z
    .end local v4    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .end local v5    # "alpha":F
    .end local v6    # "myHeight":I
    .end local v8    # "hintChanged":Z
    .end local v9    # "sizeChanged":Z
    .local v7, "creating":Z
    .local v11, "myWidth":I
    .local v14, "myHeight":I
    .local v15, "sizeChanged":Z
    .restart local v17    # "hintChanged":Z
    .restart local v24    # "visibleChanged":Z
    .local v25, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v26    # "surfaceLifecycleStrategyChanged":Z
    .restart local v27    # "alpha":F
    .restart local v30    # "alphaChanged":Z
    .restart local v33    # "formatChanged":Z
    .restart local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .restart local v37    # "relativeZChanged":Z
    goto :goto_681

    .end local v17    # "hintChanged":Z
    .end local v26    # "surfaceLifecycleStrategyChanged":Z
    .end local v27    # "alpha":F
    .end local v30    # "alphaChanged":Z
    .end local v33    # "formatChanged":Z
    .end local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .end local v37    # "relativeZChanged":Z
    .restart local v1    # "creating":Z
    .restart local v2    # "alphaChanged":Z
    .restart local v3    # "visibleChanged":Z
    .restart local v5    # "alpha":F
    .restart local v6    # "myHeight":I
    .local v7, "myWidth":I
    .restart local v8    # "hintChanged":Z
    .restart local v9    # "sizeChanged":Z
    .local v11, "surfaceLifecycleStrategyChanged":Z
    .local v14, "viewRoot":Landroid/view/ViewRootImpl;
    .local v15, "relativeZChanged":Z
    .local v24, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .local v25, "formatChanged":Z
    :catch_666
    move-exception v0

    move/from16 v30, v2

    move/from16 v27, v5

    move/from16 v17, v8

    move/from16 v26, v11

    move-object/from16 v35, v14

    move/from16 v37, v15

    move-object/from16 v8, v23

    move/from16 v33, v25

    move v14, v6

    move v11, v7

    move v15, v9

    move-object/from16 v9, v22

    move-object/from16 v25, v24

    move v7, v1

    move/from16 v24, v3

    .line 1325
    .end local v1    # "creating":Z
    .end local v2    # "alphaChanged":Z
    .end local v3    # "visibleChanged":Z
    .end local v5    # "alpha":F
    .end local v6    # "myHeight":I
    .end local v8    # "hintChanged":Z
    .end local v9    # "sizeChanged":Z
    .local v0, "ex":Ljava/lang/Exception;
    .local v7, "creating":Z
    .local v11, "myWidth":I
    .local v14, "myHeight":I
    .local v15, "sizeChanged":Z
    .restart local v17    # "hintChanged":Z
    .local v24, "visibleChanged":Z
    .local v25, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v26    # "surfaceLifecycleStrategyChanged":Z
    .restart local v27    # "alpha":F
    .restart local v30    # "alphaChanged":Z
    .restart local v33    # "formatChanged":Z
    .restart local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .restart local v37    # "relativeZChanged":Z
    :goto_681
    const-string v1, "Exception configuring surface"

    invoke-static {v13, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1327
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_686
    sget-boolean v0, Landroid/view/SurfaceView;->DEBUG:Z

    if-eqz v0, :cond_6da

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Layout: x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 1329
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v10, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", frame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v10, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1327
    invoke-static {v13, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1332
    :cond_6da
    :goto_6da
    return-void

    .line 1137
    .end local v7    # "creating":Z
    .end local v11    # "myWidth":I
    .end local v15    # "sizeChanged":Z
    .end local v16    # "hdrHeadroomChanged":Z
    .end local v17    # "hintChanged":Z
    .end local v18    # "windowVisibleChanged":Z
    .end local v19    # "positionChanged":Z
    .end local v20    # "layoutSizeChanged":Z
    .end local v24    # "visibleChanged":Z
    .end local v25    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .end local v26    # "surfaceLifecycleStrategyChanged":Z
    .end local v27    # "alpha":F
    .end local v30    # "alphaChanged":Z
    .end local v33    # "formatChanged":Z
    .end local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    .end local v37    # "relativeZChanged":Z
    .local v14, "viewRoot":Landroid/view/ViewRootImpl;
    :cond_6db
    move-object/from16 v35, v14

    .line 1138
    .end local v14    # "viewRoot":Landroid/view/ViewRootImpl;
    .restart local v35    # "viewRoot":Landroid/view/ViewRootImpl;
    :goto_6dd
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->notifySurfaceDestroyed()V

    .line 1139
    const/4 v1, 0x0

    invoke-direct {v10, v1}, Landroid/view/SurfaceView;->releaseSurfaces(Z)V

    .line 1140
    return-void
.end method

.method public blacklist vriDrawStarted(Z)V
    .registers 6
    .param p1, "isWmSync"    # Z

    .line 1397
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 1398
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    iget-object v1, p0, Landroid/view/SurfaceView;->mSyncGroups:Landroid/util/ArraySet;

    monitor-enter v1

    .line 1399
    if-eqz p1, :cond_21

    if-eqz v0, :cond_21

    .line 1400
    :try_start_b
    iget-object v2, p0, Landroid/view/SurfaceView;->mSyncGroups:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_21

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/window/SurfaceSyncGroup;

    .line 1401
    .local v3, "syncGroup":Landroid/window/SurfaceSyncGroup;
    invoke-virtual {v0, v3}, Landroid/view/ViewRootImpl;->addToSync(Landroid/window/SurfaceSyncGroup;)V

    .line 1402
    .end local v3    # "syncGroup":Landroid/window/SurfaceSyncGroup;
    goto :goto_11

    .line 1404
    :cond_21
    iget-object v2, p0, Landroid/view/SurfaceView;->mSyncGroups:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->clear()V

    .line 1405
    monitor-exit v1

    .line 1406
    return-void

    .line 1405
    :catchall_28
    move-exception v2

    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_b .. :try_end_2a} :catchall_28

    throw v2
.end method
