.class public Landroid/media/tv/ad/TvAdView;
.super Landroid/view/ViewGroup;
.source "TvAdView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/media/tv/ad/TvAdView$MySessionCallback;,
        Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;,
        Landroid/media/tv/ad/TvAdView$TvAdCallback;
    }
.end annotation


# static fields
.field private static final blacklist DEBUG:Z = false

.field public static final blacklist ERROR_KEY_ERROR_CODE:Ljava/lang/String; = "error_code"

.field public static final blacklist ERROR_KEY_METHOD_NAME:Ljava/lang/String; = "method_name"

.field private static final blacklist TAG:Ljava/lang/String; = "TvAdView"


# instance fields
.field private final blacklist mAttrs:Landroid/util/AttributeSet;

.field private blacklist mCallback:Landroid/media/tv/ad/TvAdView$TvAdCallback;

.field private blacklist mCallbackExecutor:Ljava/util/concurrent/Executor;

.field private final blacklist mCallbackLock:Ljava/lang/Object;

.field private final blacklist mDefStyleAttr:I

.field private final blacklist mFinishedInputEventCallback:Landroid/media/tv/ad/TvAdManager$Session$FinishedInputEventCallback;

.field private final blacklist mHandler:Landroid/os/Handler;

.field private blacklist mMediaViewCreated:Z

.field private blacklist mMediaViewFrame:Landroid/graphics/Rect;

.field private blacklist mOnUnhandledInputEventListener:Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;

.field private final blacklist mParser:Landroid/content/res/XmlResourceParser;

.field private blacklist mSession:Landroid/media/tv/ad/TvAdManager$Session;

.field private blacklist mSessionCallback:Landroid/media/tv/ad/TvAdView$MySessionCallback;

.field private blacklist mSurface:Landroid/view/Surface;

.field private blacklist mSurfaceChanged:Z

.field private blacklist mSurfaceFormat:I

.field private blacklist mSurfaceHeight:I

.field private final blacklist mSurfaceHolderCallback:Landroid/view/SurfaceHolder$Callback;

.field private blacklist mSurfaceView:Landroid/view/SurfaceView;

.field private blacklist mSurfaceViewBottom:I

.field private blacklist mSurfaceViewLeft:I

.field private blacklist mSurfaceViewRight:I

.field private blacklist mSurfaceViewTop:I

.field private blacklist mSurfaceWidth:I

.field private final blacklist mTvAdManager:Landroid/media/tv/ad/TvAdManager;

.field private blacklist mUseRequestedSurfaceLayout:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCallback(Landroid/media/tv/ad/TvAdView;)Landroid/media/tv/ad/TvAdView$TvAdCallback;
    .registers 1

    iget-object p0, p0, Landroid/media/tv/ad/TvAdView;->mCallback:Landroid/media/tv/ad/TvAdView$TvAdCallback;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCallbackExecutor(Landroid/media/tv/ad/TvAdView;)Ljava/util/concurrent/Executor;
    .registers 1

    iget-object p0, p0, Landroid/media/tv/ad/TvAdView;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCallbackLock(Landroid/media/tv/ad/TvAdView;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/media/tv/ad/TvAdView;->mCallbackLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSessionCallback(Landroid/media/tv/ad/TvAdView;)Landroid/media/tv/ad/TvAdView$MySessionCallback;
    .registers 1

    iget-object p0, p0, Landroid/media/tv/ad/TvAdView;->mSessionCallback:Landroid/media/tv/ad/TvAdView$MySessionCallback;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSurface(Landroid/media/tv/ad/TvAdView;)Landroid/view/Surface;
    .registers 1

    iget-object p0, p0, Landroid/media/tv/ad/TvAdView;->mSurface:Landroid/view/Surface;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSurfaceChanged(Landroid/media/tv/ad/TvAdView;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceChanged:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSurfaceFormat(Landroid/media/tv/ad/TvAdView;)I
    .registers 1

    iget p0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceFormat:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSurfaceHeight(Landroid/media/tv/ad/TvAdView;)I
    .registers 1

    iget p0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceHeight:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSurfaceWidth(Landroid/media/tv/ad/TvAdView;)I
    .registers 1

    iget p0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceWidth:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmMediaViewCreated(Landroid/media/tv/ad/TvAdView;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewCreated:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmMediaViewFrame(Landroid/media/tv/ad/TvAdView;Landroid/graphics/Rect;)V
    .registers 2

    iput-object p1, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewFrame:Landroid/graphics/Rect;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSession(Landroid/media/tv/ad/TvAdView;Landroid/media/tv/ad/TvAdManager$Session;)V
    .registers 2

    iput-object p1, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSessionCallback(Landroid/media/tv/ad/TvAdView;Landroid/media/tv/ad/TvAdView$MySessionCallback;)V
    .registers 2

    iput-object p1, p0, Landroid/media/tv/ad/TvAdView;->mSessionCallback:Landroid/media/tv/ad/TvAdView$MySessionCallback;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSurface(Landroid/media/tv/ad/TvAdView;Landroid/view/Surface;)V
    .registers 2

    iput-object p1, p0, Landroid/media/tv/ad/TvAdView;->mSurface:Landroid/view/Surface;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSurfaceChanged(Landroid/media/tv/ad/TvAdView;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceChanged:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSurfaceFormat(Landroid/media/tv/ad/TvAdView;I)V
    .registers 2

    iput p1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceFormat:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSurfaceHeight(Landroid/media/tv/ad/TvAdView;I)V
    .registers 2

    iput p1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceHeight:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSurfaceViewBottom(Landroid/media/tv/ad/TvAdView;I)V
    .registers 2

    iput p1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceViewBottom:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSurfaceViewLeft(Landroid/media/tv/ad/TvAdView;I)V
    .registers 2

    iput p1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceViewLeft:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSurfaceViewRight(Landroid/media/tv/ad/TvAdView;I)V
    .registers 2

    iput p1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceViewRight:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSurfaceViewTop(Landroid/media/tv/ad/TvAdView;I)V
    .registers 2

    iput p1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceViewTop:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSurfaceWidth(Landroid/media/tv/ad/TvAdView;I)V
    .registers 2

    iput p1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceWidth:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmUseRequestedSurfaceLayout(Landroid/media/tv/ad/TvAdView;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/media/tv/ad/TvAdView;->mUseRequestedSurfaceLayout:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcreateSessionMediaView(Landroid/media/tv/ad/TvAdView;)V
    .registers 1

    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->createSessionMediaView()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mdispatchSurfaceChanged(Landroid/media/tv/ad/TvAdView;III)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/media/tv/ad/TvAdView;->dispatchSurfaceChanged(III)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mrelayoutSessionMediaView(Landroid/media/tv/ad/TvAdView;)V
    .registers 1

    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->relayoutSessionMediaView()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetSessionSurface(Landroid/media/tv/ad/TvAdView;Landroid/view/Surface;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/media/tv/ad/TvAdView;->setSessionSurface(Landroid/view/Surface;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 140
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Landroid/media/tv/ad/TvAdView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 141
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 144
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/media/tv/ad/TvAdView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 145
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .line 149
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 79
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mHandler:Landroid/os/Handler;

    .line 80
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mCallbackLock:Ljava/lang/Object;

    .line 110
    new-instance v0, Landroid/media/tv/ad/TvAdView$1;

    invoke-direct {v0, p0}, Landroid/media/tv/ad/TvAdView$1;-><init>(Landroid/media/tv/ad/TvAdView;)V

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceHolderCallback:Landroid/view/SurfaceHolder$Callback;

    .line 342
    new-instance v0, Landroid/media/tv/ad/TvAdView$3;

    invoke-direct {v0, p0}, Landroid/media/tv/ad/TvAdView$3;-><init>(Landroid/media/tv/ad/TvAdView;)V

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mFinishedInputEventCallback:Landroid/media/tv/ad/TvAdManager$Session$FinishedInputEventCallback;

    .line 150
    invoke-static {p2}, Landroid/content/res/Resources;->getAttributeSetSourceResId(Landroid/util/AttributeSet;)I

    move-result v0

    .line 151
    .local v0, "sourceResId":I
    const-string v1, "TvAdView"

    if-eqz v0, :cond_3f

    .line 152
    const-string v2, "Build local AttributeSet"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1

    iput-object v1, p0, Landroid/media/tv/ad/TvAdView;->mParser:Landroid/content/res/XmlResourceParser;

    .line 154
    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mParser:Landroid/content/res/XmlResourceParser;

    invoke-static {v1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v1

    iput-object v1, p0, Landroid/media/tv/ad/TvAdView;->mAttrs:Landroid/util/AttributeSet;

    goto :goto_49

    .line 156
    :cond_3f
    const-string v2, "Use passed in AttributeSet"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/media/tv/ad/TvAdView;->mParser:Landroid/content/res/XmlResourceParser;

    .line 158
    iput-object p2, p0, Landroid/media/tv/ad/TvAdView;->mAttrs:Landroid/util/AttributeSet;

    .line 160
    :goto_49
    iput p3, p0, Landroid/media/tv/ad/TvAdView;->mDefStyleAttr:I

    .line 161
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->resetSurfaceView()V

    .line 162
    invoke-virtual {p0}, Landroid/media/tv/ad/TvAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "tv_ad"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/tv/ad/TvAdManager;

    iput-object v1, p0, Landroid/media/tv/ad/TvAdView;->mTvAdManager:Landroid/media/tv/ad/TvAdManager;

    .line 163
    return-void
.end method

.method private blacklist createSessionMediaView()V
    .registers 3

    .line 290
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Landroid/media/tv/ad/TvAdView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewCreated:Z

    if-eqz v0, :cond_f

    goto :goto_20

    .line 293
    :cond_f
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->getViewFrameOnScreen()Landroid/graphics/Rect;

    move-result-object v0

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewFrame:Landroid/graphics/Rect;

    .line 294
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewFrame:Landroid/graphics/Rect;

    invoke-virtual {v0, p0, v1}, Landroid/media/tv/ad/TvAdManager$Session;->createMediaView(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 295
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewCreated:Z

    .line 296
    return-void

    .line 291
    :cond_20
    :goto_20
    return-void
.end method

.method private blacklist dispatchSurfaceChanged(III)V
    .registers 5
    .param p1, "format"    # I
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 336
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-nez v0, :cond_5

    .line 337
    return-void

    .line 339
    :cond_5
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, p1, p2, p3}, Landroid/media/tv/ad/TvAdManager$Session;->dispatchSurfaceChanged(III)V

    .line 340
    return-void
.end method

.method private blacklist getViewFrameOnScreen()Landroid/graphics/Rect;
    .registers 4

    .line 320
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 321
    .local v0, "frame":Landroid/graphics/Rect;
    invoke-virtual {p0, v0}, Landroid/media/tv/ad/TvAdView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 322
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 323
    .local v1, "frameF":Landroid/graphics/RectF;
    invoke-virtual {p0}, Landroid/media/tv/ad/TvAdView;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 324
    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    .line 325
    return-object v0
.end method

.method private blacklist relayoutSessionMediaView()V
    .registers 3

    .line 308
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_24

    invoke-virtual {p0}, Landroid/media/tv/ad/TvAdView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-boolean v0, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewCreated:Z

    if-nez v0, :cond_f

    goto :goto_24

    .line 311
    :cond_f
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->getViewFrameOnScreen()Landroid/graphics/Rect;

    move-result-object v0

    .line 312
    .local v0, "viewFrame":Landroid/graphics/Rect;
    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewFrame:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 313
    return-void

    .line 315
    :cond_1c
    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v1, v0}, Landroid/media/tv/ad/TvAdManager$Session;->relayoutMediaView(Landroid/graphics/Rect;)V

    .line 316
    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewFrame:Landroid/graphics/Rect;

    .line 317
    return-void

    .line 309
    .end local v0    # "viewFrame":Landroid/graphics/Rect;
    :cond_24
    :goto_24
    return-void
.end method

.method private blacklist removeSessionMediaView()V
    .registers 2

    .line 299
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewCreated:Z

    if-nez v0, :cond_9

    goto :goto_15

    .line 302
    :cond_9
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0}, Landroid/media/tv/ad/TvAdManager$Session;->removeMediaView()V

    .line 303
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewCreated:Z

    .line 304
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mMediaViewFrame:Landroid/graphics/Rect;

    .line 305
    return-void

    .line 300
    :cond_15
    :goto_15
    return-void
.end method

.method private blacklist resetInternal()V
    .registers 3

    .line 277
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSessionCallback:Landroid/media/tv/ad/TvAdView$MySessionCallback;

    .line 278
    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v1, :cond_1a

    .line 279
    invoke-direct {p0, v0}, Landroid/media/tv/ad/TvAdView;->setSessionSurface(Landroid/view/Surface;)V

    .line 280
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->removeSessionMediaView()V

    .line 281
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/media/tv/ad/TvAdView;->mUseRequestedSurfaceLayout:Z

    .line 282
    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v1}, Landroid/media/tv/ad/TvAdManager$Session;->release()V

    .line 283
    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    .line 284
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->resetSurfaceView()V

    .line 286
    :cond_1a
    return-void
.end method

.method private blacklist resetSurfaceView()V
    .registers 5

    .line 244
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_14

    .line 245
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceHolderCallback:Landroid/view/SurfaceHolder$Callback;

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 246
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p0, v0}, Landroid/media/tv/ad/TvAdView;->removeView(Landroid/view/View;)V

    .line 248
    :cond_14
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurface:Landroid/view/Surface;

    .line 249
    new-instance v0, Landroid/media/tv/ad/TvAdView$2;

    invoke-virtual {p0}, Landroid/media/tv/ad/TvAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Landroid/media/tv/ad/TvAdView;->mAttrs:Landroid/util/AttributeSet;

    iget v3, p0, Landroid/media/tv/ad/TvAdView;->mDefStyleAttr:I

    invoke-direct {v0, p0, v1, v2, v3}, Landroid/media/tv/ad/TvAdView$2;-><init>(Landroid/media/tv/ad/TvAdView;Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    .line 256
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setSecure(Z)V

    .line 257
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    iget-object v2, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceHolderCallback:Landroid/view/SurfaceHolder$Callback;

    invoke-interface {v0, v2}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 258
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    const/4 v2, -0x3

    invoke-interface {v0, v2}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 260
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/SurfaceView;->setZOrderOnTop(Z)V

    .line 261
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setZOrderMediaOverlay(Z)V

    .line 263
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p0, v0}, Landroid/media/tv/ad/TvAdView;->addView(Landroid/view/View;)V

    .line 264
    return-void
.end method

.method private blacklist setSessionSurface(Landroid/view/Surface;)V
    .registers 3
    .param p1, "surface"    # Landroid/view/Surface;

    .line 329
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-nez v0, :cond_5

    .line 330
    return-void

    .line 332
    :cond_5
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, p1}, Landroid/media/tv/ad/TvAdManager$Session;->setSurface(Landroid/view/Surface;)V

    .line 333
    return-void
.end method

.method private blacklist unsetTvView()Z
    .registers 3

    .line 187
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0}, Landroid/media/tv/ad/TvAdManager$Session;->getInputSession()Landroid/media/tv/TvInputManager$Session;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_1e

    .line 190
    :cond_d
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0}, Landroid/media/tv/ad/TvAdManager$Session;->getInputSession()Landroid/media/tv/TvInputManager$Session;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/tv/TvInputManager$Session;->setAdSession(Landroid/media/tv/ad/TvAdManager$Session;)V

    .line 191
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, v1}, Landroid/media/tv/ad/TvAdManager$Session;->setInputSession(Landroid/media/tv/TvInputManager$Session;)V

    .line 192
    const/4 v0, 0x1

    return v0

    .line 188
    :cond_1e
    :goto_1e
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public blacklist clearCallback()V
    .registers 3

    .line 660
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mCallbackLock:Ljava/lang/Object;

    monitor-enter v0

    .line 661
    const/4 v1, 0x0

    :try_start_4
    iput-object v1, p0, Landroid/media/tv/ad/TvAdView;->mCallback:Landroid/media/tv/ad/TvAdView$TvAdCallback;

    .line 662
    iput-object v1, p0, Landroid/media/tv/ad/TvAdView;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 663
    monitor-exit v0

    .line 664
    return-void

    .line 663
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public blacklist clearOnUnhandledInputEventListener()V
    .registers 2

    .line 420
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mOnUnhandledInputEventListener:Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;

    .line 421
    return-void
.end method

.method public whitelist dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 8
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 425
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 426
    return v1

    .line 428
    :cond_8
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    const/4 v2, 0x0

    if-nez v0, :cond_e

    .line 429
    return v2

    .line 431
    :cond_e
    invoke-virtual {p1}, Landroid/view/KeyEvent;->copy()Landroid/view/KeyEvent;

    move-result-object v0

    .line 432
    .local v0, "copiedEvent":Landroid/view/InputEvent;
    iget-object v3, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    iget-object v4, p0, Landroid/media/tv/ad/TvAdView;->mFinishedInputEventCallback:Landroid/media/tv/ad/TvAdManager$Session$FinishedInputEventCallback;

    iget-object v5, p0, Landroid/media/tv/ad/TvAdView;->mHandler:Landroid/os/Handler;

    invoke-virtual {v3, v0, v0, v4, v5}, Landroid/media/tv/ad/TvAdManager$Session;->dispatchInputEvent(Landroid/view/InputEvent;Ljava/lang/Object;Landroid/media/tv/ad/TvAdManager$Session$FinishedInputEventCallback;Landroid/os/Handler;)I

    move-result v3

    .line 434
    .local v3, "ret":I
    if-eqz v3, :cond_1f

    goto :goto_20

    :cond_1f
    move v1, v2

    :goto_20
    return v1
.end method

.method public blacklist dispatchUnhandledInputEvent(Landroid/view/InputEvent;)Z
    .registers 3
    .param p1, "event"    # Landroid/view/InputEvent;

    .line 374
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mOnUnhandledInputEventListener:Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;

    if-eqz v0, :cond_e

    .line 375
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mOnUnhandledInputEventListener:Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;

    invoke-interface {v0, p1}, Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;->onUnhandledInputEvent(Landroid/view/InputEvent;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 376
    const/4 v0, 0x1

    return v0

    .line 379
    :cond_e
    invoke-virtual {p0, p1}, Landroid/media/tv/ad/TvAdView;->onUnhandledInputEvent(Landroid/view/InputEvent;)Z

    move-result v0

    return v0
.end method

.method public blacklist getAdSession()Landroid/media/tv/ad/TvAdManager$Session;
    .registers 2

    .line 668
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    return-object v0
.end method

.method public blacklist getOnUnhandledInputEventListener()Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;
    .registers 2

    .line 413
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mOnUnhandledInputEventListener:Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;

    return-object v0
.end method

.method public blacklist notifyError(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 4
    .param p1, "errMsg"    # Ljava/lang/String;
    .param p2, "params"    # Landroid/os/Bundle;

    .line 591
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_9

    .line 592
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, p1, p2}, Landroid/media/tv/ad/TvAdManager$Session;->notifyError(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 594
    :cond_9
    return-void
.end method

.method public blacklist notifyTvMessage(ILandroid/os/Bundle;)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "data"    # Landroid/os/Bundle;

    .line 615
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_9

    .line 616
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, p1, p2}, Landroid/media/tv/ad/TvAdManager$Session;->notifyTvMessage(ILandroid/os/Bundle;)V

    .line 618
    :cond_9
    return-void
.end method

.method public whitelist onAttachedToWindow()V
    .registers 1

    .line 197
    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    .line 198
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->createSessionMediaView()V

    .line 199
    return-void
.end method

.method public whitelist onDetachedFromWindow()V
    .registers 1

    .line 203
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->removeSessionMediaView()V

    .line 204
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    .line 205
    return-void
.end method

.method public whitelist onLayout(ZIIII)V
    .registers 11
    .param p1, "changed"    # Z
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I

    .line 213
    iget-boolean v0, p0, Landroid/media/tv/ad/TvAdView;->mUseRequestedSurfaceLayout:Z

    if-eqz v0, :cond_12

    .line 214
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    iget v1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceViewLeft:I

    iget v2, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceViewTop:I

    iget v3, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceViewRight:I

    iget v4, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceViewBottom:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/SurfaceView;->layout(IIII)V

    goto :goto_1c

    .line 217
    :cond_12
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    sub-int v1, p4, p2

    sub-int v2, p5, p3

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/view/SurfaceView;->layout(IIII)V

    .line 219
    :goto_1c
    return-void
.end method

.method public whitelist onMeasure(II)V
    .registers 8
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .line 223
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0, p1, p2}, Landroid/view/SurfaceView;->measure(II)V

    .line 224
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getMeasuredWidth()I

    move-result v0

    .line 225
    .local v0, "width":I
    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getMeasuredHeight()I

    move-result v1

    .line 226
    .local v1, "height":I
    iget-object v2, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v2}, Landroid/view/SurfaceView;->getMeasuredState()I

    move-result v2

    .line 227
    .local v2, "childState":I
    invoke-static {v0, p1, v2}, Landroid/media/tv/ad/TvAdView;->resolveSizeAndState(III)I

    move-result v3

    shl-int/lit8 v4, v2, 0x10

    .line 228
    invoke-static {v1, p2, v4}, Landroid/media/tv/ad/TvAdView;->resolveSizeAndState(III)I

    move-result v4

    .line 227
    invoke-virtual {p0, v3, v4}, Landroid/media/tv/ad/TvAdView;->setMeasuredDimension(II)V

    .line 230
    return-void
.end method

.method public blacklist onUnhandledInputEvent(Landroid/view/InputEvent;)Z
    .registers 3
    .param p1, "event"    # Landroid/view/InputEvent;

    .line 392
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist onVisibilityChanged(Landroid/view/View;I)V
    .registers 4
    .param p1, "changedView"    # Landroid/view/View;
    .param p2, "visibility"    # I

    .line 234
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onVisibilityChanged(Landroid/view/View;I)V

    .line 235
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0, p2}, Landroid/view/SurfaceView;->setVisibility(I)V

    .line 236
    if-nez p2, :cond_e

    .line 237
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->createSessionMediaView()V

    goto :goto_11

    .line 239
    :cond_e
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->removeSessionMediaView()V

    .line 241
    :goto_11
    return-void
.end method

.method public blacklist prepareAdService(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;

    .line 449
    new-instance v0, Landroid/media/tv/ad/TvAdView$MySessionCallback;

    invoke-direct {v0, p0, p1}, Landroid/media/tv/ad/TvAdView$MySessionCallback;-><init>(Landroid/media/tv/ad/TvAdView;Ljava/lang/String;)V

    iput-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSessionCallback:Landroid/media/tv/ad/TvAdView$MySessionCallback;

    .line 450
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mTvAdManager:Landroid/media/tv/ad/TvAdManager;

    if-eqz v0, :cond_14

    .line 451
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mTvAdManager:Landroid/media/tv/ad/TvAdManager;

    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mSessionCallback:Landroid/media/tv/ad/TvAdView$MySessionCallback;

    iget-object v2, p0, Landroid/media/tv/ad/TvAdView;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2, v1, v2}, Landroid/media/tv/ad/TvAdManager;->createSession(Ljava/lang/String;Ljava/lang/String;Landroid/media/tv/ad/TvAdManager$SessionCallback;Landroid/os/Handler;)V

    .line 453
    :cond_14
    return-void
.end method

.method public blacklist reset()V
    .registers 1

    .line 273
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->resetInternal()V

    .line 274
    return-void
.end method

.method public blacklist resetAdService()V
    .registers 2

    .line 493
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_9

    .line 494
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0}, Landroid/media/tv/ad/TvAdManager$Session;->resetAdService()V

    .line 496
    :cond_9
    return-void
.end method

.method public blacklist sendCurrentChannelUri(Landroid/net/Uri;)V
    .registers 3
    .param p1, "channelUri"    # Landroid/net/Uri;

    .line 522
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_9

    .line 523
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, p1}, Landroid/media/tv/ad/TvAdManager$Session;->sendCurrentChannelUri(Landroid/net/Uri;)V

    .line 525
    :cond_9
    return-void
.end method

.method public blacklist sendCurrentTvInputId(Ljava/lang/String;)V
    .registers 3
    .param p1, "inputId"    # Ljava/lang/String;

    .line 550
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_9

    .line 551
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, p1}, Landroid/media/tv/ad/TvAdManager$Session;->sendCurrentTvInputId(Ljava/lang/String;)V

    .line 553
    :cond_9
    return-void
.end method

.method public blacklist sendCurrentVideoBounds(Landroid/graphics/Rect;)V
    .registers 3
    .param p1, "bounds"    # Landroid/graphics/Rect;

    .line 507
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_9

    .line 508
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, p1}, Landroid/media/tv/ad/TvAdManager$Session;->sendCurrentVideoBounds(Landroid/graphics/Rect;)V

    .line 510
    :cond_9
    return-void
.end method

.method public blacklist sendSigningResult(Ljava/lang/String;[B)V
    .registers 4
    .param p1, "signingId"    # Ljava/lang/String;
    .param p2, "result"    # [B

    .line 570
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_9

    .line 571
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, p1, p2}, Landroid/media/tv/ad/TvAdManager$Session;->sendSigningResult(Ljava/lang/String;[B)V

    .line 573
    :cond_9
    return-void
.end method

.method public blacklist sendTrackInfoList(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/tv/TvTrackInfo;",
            ">;)V"
        }
    .end annotation

    .line 534
    .local p1, "tracks":Ljava/util/List;, "Ljava/util/List<Landroid/media/tv/TvTrackInfo;>;"
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_9

    .line 535
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, p1}, Landroid/media/tv/ad/TvAdManager$Session;->sendTrackInfoList(Ljava/util/List;)V

    .line 537
    :cond_9
    return-void
.end method

.method public blacklist setCallback(Ljava/util/concurrent/Executor;Landroid/media/tv/ad/TvAdView$TvAdCallback;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/media/tv/ad/TvAdView$TvAdCallback;

    .line 647
    const-class v0, Landroid/annotation/NonNull;

    const/4 v1, 0x0

    invoke-static {v0, v1, p2}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Landroid/annotation/NonNull;Ljava/lang/Object;)V

    .line 648
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mCallbackLock:Ljava/lang/Object;

    monitor-enter v0

    .line 649
    :try_start_9
    iput-object p1, p0, Landroid/media/tv/ad/TvAdView;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 650
    iput-object p2, p0, Landroid/media/tv/ad/TvAdView;->mCallback:Landroid/media/tv/ad/TvAdView$TvAdCallback;

    .line 651
    monitor-exit v0

    .line 652
    return-void

    .line 651
    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public blacklist setOnUnhandledInputEventListener(Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;)V
    .registers 2
    .param p1, "listener"    # Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;

    .line 401
    iput-object p1, p0, Landroid/media/tv/ad/TvAdView;->mOnUnhandledInputEventListener:Landroid/media/tv/ad/TvAdView$OnUnhandledInputEventListener;

    .line 402
    return-void
.end method

.method public blacklist setTvView(Landroid/media/tv/TvView;)Z
    .registers 4
    .param p1, "tvView"    # Landroid/media/tv/TvView;

    .line 174
    if-nez p1, :cond_7

    .line 175
    invoke-direct {p0}, Landroid/media/tv/ad/TvAdView;->unsetTvView()Z

    move-result v0

    return v0

    .line 177
    :cond_7
    invoke-virtual {p1}, Landroid/media/tv/TvView;->getInputSession()Landroid/media/tv/TvInputManager$Session;

    move-result-object v0

    .line 178
    .local v0, "inputSession":Landroid/media/tv/TvInputManager$Session;
    if-eqz v0, :cond_1e

    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-nez v1, :cond_12

    goto :goto_1e

    .line 181
    :cond_12
    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v1, v0}, Landroid/media/tv/ad/TvAdManager$Session;->setInputSession(Landroid/media/tv/TvInputManager$Session;)V

    .line 182
    iget-object v1, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0, v1}, Landroid/media/tv/TvInputManager$Session;->setAdSession(Landroid/media/tv/ad/TvAdManager$Session;)V

    .line 183
    const/4 v1, 0x1

    return v1

    .line 179
    :cond_1e
    :goto_1e
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist startAdService()V
    .registers 2

    .line 465
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_9

    .line 466
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0}, Landroid/media/tv/ad/TvAdManager$Session;->startAdService()V

    .line 468
    :cond_9
    return-void
.end method

.method public blacklist stopAdService()V
    .registers 2

    .line 479
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    if-eqz v0, :cond_9

    .line 480
    iget-object v0, p0, Landroid/media/tv/ad/TvAdView;->mSession:Landroid/media/tv/ad/TvAdManager$Session;

    invoke-virtual {v0}, Landroid/media/tv/ad/TvAdManager$Session;->stopAdService()V

    .line 482
    :cond_9
    return-void
.end method
