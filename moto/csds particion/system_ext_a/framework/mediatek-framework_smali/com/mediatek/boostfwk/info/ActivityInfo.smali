.class public final Lcom/mediatek/boostfwk/info/ActivityInfo;
.super Ljava/lang/Object;
.source "ActivityInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;,
        Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;
    }
.end annotation


# static fields
.field private static final blacklist DEFAULT_MIN_FLING_VELOCITY:I = 0x1f4

.field private static final blacklist DEFAULT_TOUCH_SLOP:I = 0x18

.field private static final blacklist LOCK:Ljava/lang/Object;

.field public static final blacklist NON_RENDER_THREAD_TID:I = -0x1

.field public static final blacklist NO_CHECKED_STATUS:I = 0x0

.field public static final blacklist PAGE_TYPE_AOSP_DESIGN:I = 0x1

.field public static final blacklist PAGE_TYPE_AOSP_DESIGN_COMPOSE:I = 0x400

.field public static final blacklist PAGE_TYPE_FLUTTER:I = 0x8

.field public static final blacklist PAGE_TYPE_SPECIAL_DESIGN:I = 0x2

.field public static final blacklist PAGE_TYPE_SPECIAL_DESIGN_FULLSCREEN_GLTHREAD:I = 0x40

.field public static final blacklist PAGE_TYPE_SPECIAL_DESIGN_MAP:I = 0x100

.field public static final blacklist PAGE_TYPE_SPECIAL_DESIGN_MUTIL_DRAW:I = 0x200

.field public static final blacklist PAGE_TYPE_SPECIAL_DESIGN_NO_ACTIVITY:I = 0x80

.field public static final blacklist PAGE_TYPE_SPECIAL_DESIGN_RO:I = 0x800

.field public static final blacklist PAGE_TYPE_WEBVIEW:I = 0x4

.field public static final blacklist PAGE_TYPE_WEBVIEW_60FPS:I = 0x20

.field public static final blacklist PAGE_TYPE_WEBVIEW_APPBRAND:I = 0x10

.field public static final blacklist SBE_MASK_BUFFER_COUNT_HINT:I = 0x10

.field public static final blacklist SBE_MASK_DEBUG_HINT:I = 0x8

.field public static final blacklist SBE_MASK_FRAME_HINT:I = 0x2

.field public static final blacklist SBE_MASK_RECUE_HINT:I = 0x1

.field public static final blacklist SBE_MASK_SKIP_FRAME_END_HINT:I = 0x4

.field private static final blacklist TAG:Ljava/lang/String; = "ActivityInfo"

.field private static blacklist instance:Lcom/mediatek/boostfwk/info/ActivityInfo;

.field private static blacklist mSBEMask:I


# instance fields
.field private final blacklist CAPACITY_DEFAULT_SIZE:I

.field private blacklist activityChangeListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist activityContext:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist attrs:Landroid/view/WindowManager$LayoutParams;

.field private blacklist density:F

.field private volatile blacklist mActivityCount:I

.field blacklist mActivityStateListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;

.field private blacklist mConfiguration:Landroid/view/ViewConfiguration;

.field private blacklist mFlutterRenderList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFlutterRenderNameList:Ljava/lang/String;

.field private blacklist mFlutterRenderTid:I

.field public blacklist mGLTaskName:Ljava/lang/String;

.field private blacklist mIsMutilDrawPage:Z

.field private blacklist mLatestFrameCapacity:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mMinimumFlingVelocity:I

.field private blacklist mPageType:I

.field private blacklist mRenderInfoArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Lcom/mediatek/boostfwk/info/RenderInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mRenderThreadTid:I

.field private blacklist mSpecificRenderSize:I

.field private blacklist mSpecificRenderStr:Ljava/lang/String;

.field private blacklist mTouchSlop:I

.field private blacklist mWeakBlastBufferQueue:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/BLASTBufferQueue;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mWeakThreadedRender:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ThreadedRenderer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mWeakThreadedRenderArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ThreadedRenderer;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mWebviewRenderPid:I

.field private blacklist packageName:Ljava/lang/String;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmActivityCount(Lcom/mediatek/boostfwk/info/ActivityInfo;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mActivityCount:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmActivityCount(Lcom/mediatek/boostfwk/info/ActivityInfo;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mActivityCount:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mnotifyActivityPause(Lcom/mediatek/boostfwk/info/ActivityInfo;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->notifyActivityPause(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mnotifyAllActivityPause(Lcom/mediatek/boostfwk/info/ActivityInfo;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->notifyAllActivityPause(Landroid/content/Context;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 126
    const/4 v0, 0x0

    sput v0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSBEMask:I

    .line 142
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/info/ActivityInfo;->instance:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 143
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/info/ActivityInfo;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 4

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityContext:Ljava/lang/ref/WeakReference;

    .line 81
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->density:F

    .line 82
    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->packageName:Ljava/lang/String;

    .line 83
    const/high16 v1, -0x80000000

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderThreadTid:I

    .line 84
    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    .line 85
    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderTid:I

    .line 90
    const/16 v1, 0x18

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mTouchSlop:I

    .line 91
    const/16 v1, 0x1f4

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mMinimumFlingVelocity:I

    .line 94
    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityChangeListeners:Ljava/util/ArrayList;

    .line 95
    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mActivityStateListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;

    .line 97
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mActivityCount:I

    .line 99
    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 122
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mIsMutilDrawPage:Z

    .line 133
    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mGLTaskName:Ljava/lang/String;

    .line 135
    const/16 v2, 0x14

    iput v2, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->CAPACITY_DEFAULT_SIZE:I

    .line 136
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mLatestFrameCapacity:Ljava/util/LinkedList;

    .line 138
    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRenderArray:Landroid/util/SparseArray;

    .line 139
    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRender:Ljava/lang/ref/WeakReference;

    .line 140
    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakBlastBufferQueue:Ljava/lang/ref/WeakReference;

    .line 146
    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderStr:Ljava/lang/String;

    .line 147
    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderSize:I

    .line 149
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderInfoArray:Landroid/util/SparseArray;

    .line 150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderList:Ljava/util/List;

    .line 151
    const-string v0, ""

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderNameList:Ljava/lang/String;

    .line 154
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityChangeListeners:Ljava/util/ArrayList;

    .line 155
    const-string v0, "JNISurfaceTextu,CrGpuMain,Chrome_InProcGp"

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderStr:Ljava/lang/String;

    .line 156
    const/4 v0, 0x3

    iput v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderSize:I

    .line 157
    return-void
.end method

.method public static blacklist clearFrameInfo()V
    .registers 2

    .line 871
    sget v0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSBEMask:I

    const v1, 0xffff

    and-int/2addr v0, v1

    sput v0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSBEMask:I

    .line 872
    return-void
.end method

.method public static blacklist containMask(I)Z
    .registers 2
    .param p0, "mask"    # I

    .line 875
    sget v0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSBEMask:I

    and-int/2addr v0, p0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;
    .registers 2

    .line 161
    sget-object v0, Lcom/mediatek/boostfwk/info/ActivityInfo;->instance:Lcom/mediatek/boostfwk/info/ActivityInfo;

    if-nez v0, :cond_17

    .line 162
    sget-object v0, Lcom/mediatek/boostfwk/info/ActivityInfo;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 163
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/info/ActivityInfo;->instance:Lcom/mediatek/boostfwk/info/ActivityInfo;

    if-nez v1, :cond_12

    .line 164
    new-instance v1, Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/info/ActivityInfo;->instance:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 166
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 168
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/info/ActivityInfo;->instance:Lcom/mediatek/boostfwk/info/ActivityInfo;

    return-object v0
.end method

.method private blacklist initialBasicInfo(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 198
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->attrs:Landroid/view/WindowManager$LayoutParams;

    .line 199
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->density:F

    .line 200
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->packageName:Ljava/lang/String;

    .line 201
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mActivityStateListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;

    if-nez v0, :cond_70

    .line 202
    new-instance v0, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;

    invoke-direct {v0, p0}, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;-><init>(Lcom/mediatek/boostfwk/info/ActivityInfo;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mActivityStateListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;

    .line 203
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_5d

    .line 204
    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 205
    .local v0, "app":Landroid/app/Application;
    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mActivityStateListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 207
    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mActivityCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mActivityCount:I

    .line 210
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mConfiguration:Landroid/view/ViewConfiguration;

    .line 211
    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mConfiguration:Landroid/view/ViewConfiguration;

    if-eqz v1, :cond_51

    .line 212
    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mConfiguration:Landroid/view/ViewConfiguration;

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mTouchSlop:I

    .line 213
    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mConfiguration:Landroid/view/ViewConfiguration;

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v1

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mMinimumFlingVelocity:I

    goto :goto_5d

    .line 215
    :cond_51
    invoke-static {}, Landroid/view/ViewConfiguration;->getTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mTouchSlop:I

    .line 216
    invoke-static {}, Landroid/view/ViewConfiguration;->getMinimumFlingVelocity()I

    move-result v1

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mMinimumFlingVelocity:I

    .line 219
    .end local v0    # "app":Landroid/app/Application;
    :cond_5d
    :goto_5d
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_67

    .line 221
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    .line 223
    :cond_67
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableSBEMbrain()Z

    move-result v0

    if-eqz v0, :cond_70

    .line 225
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->getInstance()Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    .line 229
    :cond_70
    return-void
.end method

.method private blacklist notifyActivityPause(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 251
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityChangeListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    .line 252
    .local v1, "listener":Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;
    invoke-interface {v1, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;->onActivityPaused(Landroid/content/Context;)V

    .line 253
    .end local v1    # "listener":Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;
    goto :goto_6

    .line 254
    :cond_16
    return-void
.end method

.method private blacklist notifyActivityUpdate(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 232
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 233
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mIsMutilDrawPage:Z

    .line 234
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->resetFeatureOption()V

    .line 235
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityChangeListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    .line 236
    .local v1, "listener":Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;
    invoke-interface {v1, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;->onChange(Landroid/content/Context;)V

    .line 237
    .end local v1    # "listener":Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;
    goto :goto_e

    .line 238
    :cond_1e
    return-void
.end method

.method private blacklist notifyAllActivityPause(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 241
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityChangeListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    .line 242
    .local v1, "listener":Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;
    invoke-interface {v1, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;->onAllActivityPaused(Landroid/content/Context;)V

    .line 243
    .end local v1    # "listener":Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;
    goto :goto_6

    .line 244
    :cond_16
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableSBEMbrain()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 246
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->tryunRegisterCallback()V

    .line 248
    :cond_1f
    return-void
.end method

.method private blacklist tryUpdateRenderInfo(ILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .registers 16
    .param p1, "pageType"    # I
    .param p2, "renderRegex"    # Ljava/lang/String;
    .param p3, "depRegex"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 497
    .local p4, "threads":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    if-eqz p2, :cond_15b

    if-nez p3, :cond_6

    goto/16 :goto_15b

    .line 501
    :cond_6
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderInfoArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 502
    .local v0, "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    if-eqz v0, :cond_13

    .line 503
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 505
    :cond_13
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 506
    .local v1, "depList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 508
    .local v2, "depTidList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    .line 510
    .local v3, "theadNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_25
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_76

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 511
    .local v5, "taskName":Ljava/lang/String;
    if-eqz v5, :cond_61

    invoke-virtual {v5, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_61

    .line 512
    new-instance v6, Lcom/mediatek/boostfwk/info/RenderInfo;

    invoke-direct {v6}, Lcom/mediatek/boostfwk/info/RenderInfo;-><init>()V

    .line 513
    .local v6, "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    iput-object v5, v6, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    .line 514
    invoke-interface {p4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iput v7, v6, Lcom/mediatek/boostfwk/info/RenderInfo;->renderTid:I

    .line 517
    if-nez v0, :cond_58

    .line 518
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v7

    .line 519
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_61

    .line 520
    :cond_58
    invoke-interface {v0, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_61

    .line 521
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 525
    .end local v6    # "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    :cond_61
    :goto_61
    if-eqz v5, :cond_75

    invoke-virtual {v5, p3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_75

    .line 526
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 527
    invoke-interface {p4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 529
    .end local v5    # "taskName":Ljava/lang/String;
    :cond_75
    goto :goto_25

    .line 532
    :cond_76
    const-string v4, ","

    const-string v5, "ActivityInfo"

    const/4 v6, 0x1

    if-eqz v0, :cond_f3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-lez v7, :cond_f3

    .line 533
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_87
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_ee

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mediatek/boostfwk/info/RenderInfo;

    .line 534
    .local v8, "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    iget-object v9, v8, Lcom/mediatek/boostfwk/info/RenderInfo;->knownDepNameList:Ljava/util/List;

    invoke-interface {v9, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 535
    iget-object v9, v8, Lcom/mediatek/boostfwk/info/RenderInfo;->knownDepTidList:Ljava/util/List;

    invoke-interface {v9, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 536
    sget-boolean v9, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v9, :cond_c1

    .line 537
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "add a new render for page "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " render->"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    :cond_c1
    if-eq p1, v6, :cond_ed

    iget-object v9, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderStr:Ljava/lang/String;

    iget-object v10, v8, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    .line 543
    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_ed

    .line 544
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderStr:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v8, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderStr:Ljava/lang/String;

    .line 545
    iget v9, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderSize:I

    add-int/2addr v9, v6

    iput v9, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderSize:I

    .line 547
    .end local v8    # "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    :cond_ed
    goto :goto_87

    .line 548
    :cond_ee
    iget-object v7, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderInfoArray:Landroid/util/SparseArray;

    invoke-virtual {v7, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 551
    :cond_f3
    if-eq p1, v6, :cond_15a

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-lez v7, :cond_15a

    .line 553
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_ff
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_132

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 555
    .local v8, "depName":Ljava/lang/String;
    iget-object v9, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderStr:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_131

    .line 556
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderStr:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderStr:Ljava/lang/String;

    .line 557
    iget v9, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderSize:I

    add-int/2addr v9, v6

    iput v9, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderSize:I

    .line 559
    .end local v8    # "depName":Ljava/lang/String;
    :cond_131
    goto :goto_ff

    .line 560
    :cond_132
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_15a

    .line 561
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "final SpecificRender="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderStr:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " size="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderSize:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    :cond_15a
    return-void

    .line 498
    .end local v0    # "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    .end local v1    # "depList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "depTidList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v3    # "theadNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_15b
    :goto_15b
    return-void
.end method

.method public static declared-synchronized blacklist updateSBEMask(IZ)I
    .registers 6
    .param p0, "mask"    # I
    .param p1, "add"    # Z

    const-class v0, Lcom/mediatek/boostfwk/info/ActivityInfo;

    monitor-enter v0

    .line 859
    if-eqz p1, :cond_b

    .line 860
    :try_start_5
    sget v1, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSBEMask:I

    or-int/2addr v1, p0

    sput v1, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSBEMask:I

    goto :goto_11

    .line 862
    :cond_b
    sget v1, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSBEMask:I

    not-int v2, p0

    and-int/2addr v1, v2

    sput v1, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSBEMask:I

    .line 864
    :goto_11
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_2f

    .line 865
    const-string v1, "ActivityInfo"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateSBEMask to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSBEMask:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 867
    :cond_2f
    sget v1, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSBEMask:I
    :try_end_31
    .catchall {:try_start_5 .. :try_end_31} :catchall_33

    monitor-exit v0

    return v1

    .line 858
    .end local p0    # "mask":I
    .end local p1    # "add":Z
    :catchall_33
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public blacklist clearMutilDrawPage()V
    .registers 2

    .line 430
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    if-eqz v0, :cond_a

    .line 431
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    and-int/lit16 v0, v0, -0x201

    iput v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 433
    :cond_a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mIsMutilDrawPage:Z

    .line 434
    return-void
.end method

.method public blacklist getBLASTBufferQueue()Landroid/graphics/BLASTBufferQueue;
    .registers 2

    .line 756
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakBlastBufferQueue:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    .line 757
    const/4 v0, 0x0

    return-object v0

    .line 759
    :cond_6
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakBlastBufferQueue:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/BLASTBufferQueue;

    return-object v0
.end method

.method public declared-synchronized blacklist getBufferCountFromProducer()I
    .registers 4

    monitor-enter p0

    .line 854
    :try_start_1
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getBLASTBufferQueue()Landroid/graphics/BLASTBufferQueue;

    move-result-object v0

    .line 855
    .local v0, "queue":Landroid/graphics/BLASTBufferQueue;
    if-nez v0, :cond_9

    const/4 v1, 0x0

    goto :goto_e

    :cond_9
    invoke-virtual {v0}, Landroid/graphics/BLASTBufferQueue;->getBufferCountFromProducer()J

    move-result-wide v1
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_10

    long-to-int v1, v1

    :goto_e
    monitor-exit p0

    return v1

    .line 853
    .end local v0    # "queue":Landroid/graphics/BLASTBufferQueue;
    .end local p0    # "this":Lcom/mediatek/boostfwk/info/ActivityInfo;
    :catchall_10
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public blacklist getContext()Landroid/content/Context;
    .registers 2

    .line 172
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityContext:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    .line 173
    const/4 v0, 0x0

    return-object v0

    .line 175
    :cond_6
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    return-object v0
.end method

.method public blacklist getDensity()F
    .registers 2

    .line 276
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->density:F

    return v0
.end method

.method public blacklist getFlutterRenderTask()Ljava/lang/String;
    .registers 2

    .line 734
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderNameList:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getFlutterRenderTaskNum()I
    .registers 2

    .line 738
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderNameList:Ljava/lang/String;

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/Util;->isEmptyStr(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderList:Ljava/util/List;

    if-eqz v0, :cond_13

    .line 739
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    .line 741
    :cond_13
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getFlutterRenderTid()I
    .registers 3

    .line 691
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderTid:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_9

    .line 692
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderTid:I

    return v0

    .line 694
    :cond_9
    invoke-static {}, Lcom/mediatek/boostfwk/utils/TasksUtil;->findFlutterRenderTidForPid()I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderTid:I

    .line 695
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderTid:I

    return v0
.end method

.method public blacklist getLastFrameCapacity()I
    .registers 3

    .line 889
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mLatestFrameCapacity:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peekLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 890
    .local v0, "result":Ljava/lang/Integer;
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gtz v1, :cond_11

    goto :goto_16

    .line 893
    :cond_11
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1

    .line 891
    :cond_16
    :goto_16
    const/4 v1, -0x1

    return v1
.end method

.method public blacklist getMinimumFlingVelocity()I
    .registers 2

    .line 901
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mMinimumFlingVelocity:I

    return v0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 2

    .line 280
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPageType()I
    .registers 7

    .line 352
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    const-string v1, "ActivityInfo"

    if-eqz v0, :cond_3f

    .line 353
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_24

    .line 354
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pageType--> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->pageType2Str()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    :cond_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pageType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceMessage(Ljava/lang/String;)V

    .line 357
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    return v0

    .line 359
    :cond_3f
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 361
    .local v0, "context":Landroid/content/Context;
    if-nez v0, :cond_4c

    .line 362
    const/16 v1, 0x80

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 363
    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    return v1

    .line 366
    :cond_4c
    iget-object v2, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderInfoArray:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    .line 368
    invoke-static {}, Lcom/mediatek/boostfwk/utils/TasksUtil;->getCurProcThreadNameMap()Ljava/util/Map;

    move-result-object v2

    .line 370
    .local v2, "threads":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    if-eqz v2, :cond_140

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5f

    goto/16 :goto_140

    .line 376
    :cond_5f
    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/TasksUtil;->hasMapTask(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mGLTaskName:Ljava/lang/String;

    if-eqz v3, :cond_6b

    .line 377
    const/16 v3, 0x102

    iput v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 379
    :cond_6b
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getWindowLayoutAttr()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/boostfwk/utils/Util;->IsFullScreen(Landroid/view/WindowManager$LayoutParams;)Z

    move-result v3

    if-eqz v3, :cond_89

    .line 380
    const/16 v3, 0x100

    invoke-virtual {p0, v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v3

    if-nez v3, :cond_83

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/TasksUtil;->hasGLTask(Ljava/util/Map;)Z

    move-result v3

    if-eqz v3, :cond_89

    .line 381
    :cond_83
    const/16 v3, 0x40

    iput v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    goto/16 :goto_117

    .line 383
    :cond_89
    invoke-static {}, Lcom/mediatek/boostfwk/utils/TasksUtil;->isAppBrand()Z

    move-result v3

    if-eqz v3, :cond_95

    .line 384
    iget v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    or-int/lit8 v3, v3, 0x12

    iput v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 386
    :cond_95
    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/TasksUtil;->isFlutterApp(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_ad

    .line 387
    iget v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    or-int/lit8 v3, v3, 0xa

    iput v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 388
    const-string v3, "\\d*.raster"

    const-string v4, "\\d*.ui"

    const/16 v5, 0x8

    invoke-direct {p0, v5, v3, v4, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->tryUpdateRenderInfo(ILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    .line 389
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->updateFlutterRenderTaskInfo()V

    .line 391
    :cond_ad
    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/TasksUtil;->isWebview(Ljava/util/Map;)Z

    move-result v3

    if-eqz v3, :cond_dd

    .line 392
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v3

    const/4 v4, 0x2

    if-gt v3, v4, :cond_d3

    .line 393
    const/16 v3, 0x18

    invoke-virtual {p0, v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v3

    if-nez v3, :cond_d3

    .line 394
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v3

    sget v4, Lcom/mediatek/boostfwk/info/ScrollState;->REFRESHRATE_60:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_d3

    .line 395
    iget v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    or-int/lit8 v3, v3, 0x22

    iput v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    goto :goto_d9

    .line 397
    :cond_d3
    iget v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    or-int/lit8 v3, v3, 0x6

    iput v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 399
    :goto_d9
    const/high16 v3, -0x80000000

    iput v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    .line 402
    :cond_dd
    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->packageName:Ljava/lang/String;

    if-eqz v3, :cond_fa

    sget-object v3, Lcom/mediatek/boostfwk/utils/Config;->GAME_FILTER_LIST:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->packageName:Ljava/lang/String;

    .line 403
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_fa

    .line 404
    iget v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    or-int/lit16 v3, v3, 0x802

    iput v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 405
    const-string v3, "Thread-\\d*"

    const-string v4, ""

    const/16 v5, 0x800

    invoke-direct {p0, v5, v3, v4, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->tryUpdateRenderInfo(ILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    .line 408
    :cond_fa
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isSpecialPageDesign()Z

    move-result v3

    if-nez v3, :cond_117

    .line 409
    const/4 v3, 0x1

    iput v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 410
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/boostfwk/utils/TasksUtil;->hasCompose(Ljava/lang/ClassLoader;)Z

    move-result v3

    if-eqz v3, :cond_117

    .line 411
    iget v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    or-int/lit16 v3, v3, 0x400

    iput v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 415
    :cond_117
    :goto_117
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_13d

    .line 416
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " finally pageType--> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->pageType2Str()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    :cond_13d
    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    return v1

    .line 372
    :cond_140
    :goto_140
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 373
    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    return v1
.end method

.method public blacklist getRenderThreadTid()I
    .registers 3

    .line 288
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderThreadTid:I

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_10

    .line 289
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/TasksUtil;->findRenderTheadTid(I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderThreadTid:I

    .line 291
    :cond_10
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderThreadTid:I

    return v0
.end method

.method public blacklist getRendersByPageType(I)Ljava/util/List;
    .registers 3
    .param p1, "pageType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/mediatek/boostfwk/info/RenderInfo;",
            ">;"
        }
    .end annotation

    .line 594
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderInfoArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public blacklist getScaledTouchSlop()I
    .registers 2

    .line 897
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mTouchSlop:I

    return v0
.end method

.method public blacklist getSpecificRenderSize()I
    .registers 2

    .line 586
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderSize:I

    return v0
.end method

.method public blacklist getSpecificRenderStr()Ljava/lang/String;
    .registers 2

    .line 590
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mSpecificRenderStr:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getThreadedRenderer()Landroid/view/ThreadedRenderer;
    .registers 2

    .line 850
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getThreadedRenderer(Z)Landroid/view/ThreadedRenderer;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getThreadedRenderer(Z)Landroid/view/ThreadedRenderer;
    .registers 16
    .param p1, "checkSurface"    # Z

    .line 789
    sget-object v0, Lcom/mediatek/boostfwk/info/ActivityInfo;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 790
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRenderArray:Landroid/util/SparseArray;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 791
    monitor-exit v0

    return-object v2

    .line 793
    :cond_a
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_e8

    .line 795
    const/4 v0, 0x0

    .line 796
    .local v0, "render":Landroid/view/ThreadedRenderer;
    const/4 v1, 0x0

    .line 798
    .local v1, "surface":Landroid/view/Surface;
    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRender:Ljava/lang/ref/WeakReference;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v3, :cond_66

    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRender:Ljava/lang/ref/WeakReference;

    .line 799
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/ThreadedRenderer;

    move-object v0, v3

    if-eqz v3, :cond_66

    .line 800
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v3

    if-le v3, v5, :cond_65

    if-eqz p1, :cond_65

    .line 802
    invoke-virtual {v0}, Landroid/view/ThreadedRenderer;->getSurface()Landroid/view/Surface;

    move-result-object v1

    .line 803
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_5c

    .line 804
    const-string v3, "ActivityInfo"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "check cache render= "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " enable="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v1, :cond_50

    .line 805
    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v8

    if-eqz v8, :cond_50

    move v8, v6

    goto :goto_51

    :cond_50
    move v8, v4

    :goto_51
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 804
    invoke-static {v3, v7}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    :cond_5c
    if-eqz v1, :cond_66

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v3

    if-eqz v3, :cond_66

    .line 808
    return-object v0

    .line 811
    :cond_65
    return-object v0

    .line 815
    :cond_66
    sget-object v3, Lcom/mediatek/boostfwk/info/ActivityInfo;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 816
    :try_start_69
    iget-object v7, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRenderArray:Landroid/util/SparseArray;

    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v7

    .line 817
    .local v7, "size":I
    if-nez v7, :cond_73

    .line 818
    monitor-exit v3

    return-object v2

    .line 823
    :cond_73
    add-int/lit8 v8, v7, -0x1

    .local v8, "i":I
    :goto_75
    if-ltz v8, :cond_de

    .line 824
    iget-object v9, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRenderArray:Landroid/util/SparseArray;

    invoke-virtual {v9, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v9

    .line 825
    .local v9, "key":I
    iget-object v10, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRenderArray:Landroid/util/SparseArray;

    invoke-virtual {v10, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/ref/WeakReference;

    .line 826
    .local v10, "weakThreadedRender":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/ThreadedRenderer;>;"
    if-eqz v10, :cond_db

    .line 827
    invoke-virtual {v10}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/ThreadedRenderer;

    move-object v0, v11

    if-eqz v11, :cond_db

    .line 828
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v11

    if-le v11, v5, :cond_d7

    if-eqz p1, :cond_d7

    .line 829
    invoke-virtual {v0}, Landroid/view/ThreadedRenderer;->getSurface()Landroid/view/Surface;

    move-result-object v11

    move-object v1, v11

    .line 830
    if-eqz v1, :cond_a5

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v11

    if-nez v11, :cond_d7

    .line 831
    :cond_a5
    sget-boolean v11, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v11, :cond_db

    .line 832
    const-string v11, "ActivityInfo"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "check render= "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " enable="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    if-eqz v1, :cond_ca

    .line 833
    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v13

    if-eqz v13, :cond_ca

    move v13, v6

    goto :goto_cb

    :cond_ca
    move v13, v4

    :goto_cb
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 832
    invoke-static {v11, v12}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_db

    .line 839
    :cond_d7
    iput-object v10, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRender:Ljava/lang/ref/WeakReference;

    .line 840
    monitor-exit v3

    return-object v0

    .line 823
    :cond_db
    :goto_db
    add-int/lit8 v8, v8, -0x1

    goto :goto_75

    .line 844
    .end local v8    # "i":I
    .end local v9    # "key":I
    .end local v10    # "weakThreadedRender":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/ThreadedRenderer;>;"
    :cond_de
    iget-object v4, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRenderArray:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->clear()V

    .line 845
    .end local v7    # "size":I
    monitor-exit v3

    .line 846
    return-object v2

    .line 845
    :catchall_e5
    move-exception v2

    monitor-exit v3
    :try_end_e7
    .catchall {:try_start_69 .. :try_end_e7} :catchall_e5

    throw v2

    .line 793
    .end local v0    # "render":Landroid/view/ThreadedRenderer;
    .end local v1    # "surface":Landroid/view/Surface;
    :catchall_e8
    move-exception v1

    :try_start_e9
    monitor-exit v0
    :try_end_ea
    .catchall {:try_start_e9 .. :try_end_ea} :catchall_e8

    throw v1
.end method

.method public blacklist getWebViewRenderPid()I
    .registers 11

    .line 648
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_9

    .line 649
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    return v0

    .line 651
    :cond_9
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 652
    .local v0, "context":Landroid/content/Context;
    const/4 v1, -0x1

    if-eqz v0, :cond_7a

    .line 653
    nop

    .line 654
    const-string v2, "activity"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    .line 655
    .local v2, "activityManager":Landroid/app/ActivityManager;
    if-nez v2, :cond_20

    .line 656
    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    .line 657
    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    return v1

    .line 660
    :cond_20
    nop

    .line 661
    invoke-virtual {v2}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v3

    .line 662
    .local v3, "processInfos":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    if-nez v3, :cond_2c

    .line 663
    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    .line 664
    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    return v1

    .line 667
    :cond_2c
    sget-object v4, Lcom/mediatek/boostfwk/utils/TasksUtil;->BLINK_WEBVIEW_PROCESS:[Ljava/lang/String;

    array-length v4, v4

    .line 668
    .local v4, "l":I
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_33
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 669
    .local v6, "p":Landroid/app/ActivityManager$RunningAppProcessInfo;
    iget-object v7, v6, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 670
    .local v7, "pName":Ljava/lang/String;
    if-nez v7, :cond_44

    .line 671
    goto :goto_33

    .line 673
    :cond_44
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_45
    if-ge v8, v4, :cond_79

    .line 674
    sget-object v9, Lcom/mediatek/boostfwk/utils/TasksUtil;->BLINK_WEBVIEW_PROCESS:[Ljava/lang/String;

    aget-object v9, v9, v8

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_76

    .line 675
    iget v1, v6, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    .line 676
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_73

    .line 677
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "findGPUProcessPid pid="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v5, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "ActivityInfo"

    invoke-static {v5, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 679
    :cond_73
    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    return v1

    .line 673
    :cond_76
    add-int/lit8 v8, v8, 0x1

    goto :goto_45

    .line 682
    .end local v6    # "p":Landroid/app/ActivityManager$RunningAppProcessInfo;
    .end local v7    # "pName":Ljava/lang/String;
    .end local v8    # "i":I
    :cond_79
    goto :goto_33

    .line 685
    .end local v2    # "activityManager":Landroid/app/ActivityManager;
    .end local v3    # "processInfos":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    .end local v4    # "l":I
    :cond_7a
    iput v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    .line 686
    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    return v1
.end method

.method public blacklist getWindowLayoutAttr()Landroid/view/WindowManager$LayoutParams;
    .registers 5

    .line 257
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->attrs:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_7

    .line 258
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->attrs:Landroid/view/WindowManager$LayoutParams;

    return-object v0

    .line 260
    :cond_7
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityContext:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 261
    return-object v1

    .line 263
    :cond_d
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 264
    .local v0, "context":Landroid/content/Context;
    const/4 v2, 0x0

    .line 265
    .local v2, "win":Landroid/view/Window;
    if-eqz v0, :cond_23

    instance-of v3, v0, Landroid/app/Activity;

    if-eqz v3, :cond_23

    .line 266
    move-object v3, v0

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 268
    :cond_23
    if-eqz v2, :cond_2e

    .line 269
    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->attrs:Landroid/view/WindowManager$LayoutParams;

    .line 270
    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->attrs:Landroid/view/WindowManager$LayoutParams;

    return-object v1

    .line 272
    :cond_2e
    return-object v1
.end method

.method public blacklist isAOSPPageDesign()Z
    .registers 2

    .line 445
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    return v0
.end method

.method public blacklist isMutilDrawPage()Z
    .registers 2

    .line 437
    const/16 v0, 0x200

    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    return v0
.end method

.method public blacklist isPage(I)Z
    .registers 3
    .param p1, "pageType"    # I

    .line 449
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    and-int/2addr v0, p1

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public blacklist isSpecialPageDesign()Z
    .registers 2

    .line 441
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    return v0
.end method

.method public blacklist markAsMutilDrawPage()V
    .registers 2

    .line 422
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    if-eqz v0, :cond_b

    .line 423
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    or-int/lit16 v0, v0, 0x200

    iput v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    goto :goto_e

    .line 425
    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mIsMutilDrawPage:Z

    .line 427
    :goto_e
    return-void
.end method

.method public blacklist pageType2Str()Ljava/lang/String;
    .registers 5

    .line 453
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-nez v0, :cond_7

    .line 454
    const-string v0, ""

    return-object v0

    .line 456
    :cond_7
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 457
    .local v0, "pageType":I
    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    if-nez v1, :cond_10

    .line 458
    const-string v1, "NO_CHECKED_STATUS"

    return-object v1

    .line 462
    :cond_10
    const/16 v1, 0x80

    invoke-virtual {p0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 463
    const-string v1, "PAGE_TYPE_SPECIAL_DESIGN_NO_ACTIVITY"

    .local v1, "result":Ljava/lang/String;
    goto/16 :goto_f1

    .line 464
    .end local v1    # "result":Ljava/lang/String;
    :cond_1c
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 465
    const-string v1, "PAGE_TYPE_AOSP_DESIGN"

    .line 466
    .restart local v1    # "result":Ljava/lang/String;
    const/16 v2, 0x400

    invoke-virtual {p0, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v2

    if-eqz v2, :cond_f1

    .line 467
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " & PAGE_TYPE_AOSP_DESIGN_COMPOSE"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_f1

    .line 469
    .end local v1    # "result":Ljava/lang/String;
    :cond_42
    const/16 v1, 0x40

    invoke-virtual {p0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 470
    const-string v1, "PAGE_TYPE_SPECIAL_DESIGN_FULLSCREEN_GLTHREAD"

    .restart local v1    # "result":Ljava/lang/String;
    goto/16 :goto_f1

    .line 472
    .end local v1    # "result":Ljava/lang/String;
    :cond_4e
    const-string v1, "PAGE_TYPE_SPECIAL_DESIGN"

    .line 473
    .restart local v1    # "result":Ljava/lang/String;
    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v2

    if-eqz v2, :cond_6a

    .line 474
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " & PAGE_TYPE_WEBVIEW"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 476
    :cond_6a
    const/16 v2, 0x8

    invoke-virtual {p0, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v2

    if-eqz v2, :cond_85

    .line 477
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " & PAGE_TYPE_FLUTTER"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 479
    :cond_85
    const/16 v2, 0x20

    invoke-virtual {p0, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v2

    if-eqz v2, :cond_a0

    .line 480
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " & PAGE_TYPE_WEBVIEW_60FPS"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 482
    :cond_a0
    const/16 v2, 0x10

    invoke-virtual {p0, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v2

    if-eqz v2, :cond_bb

    .line 483
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " & PAGE_TYPE_WEBVIEW_APPBRAND"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 485
    :cond_bb
    const/16 v2, 0x100

    invoke-virtual {p0, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v2

    if-eqz v2, :cond_d6

    .line 486
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " & PAGE_TYPE_SPECIAL_DESIGN_MAP"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 488
    :cond_d6
    const/16 v2, 0x200

    invoke-virtual {p0, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v2

    if-eqz v2, :cond_f1

    .line 489
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " & PAGE_TYPE_SPECIAL_DESIGN_MUTIL_DRAW"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 492
    :cond_f1
    :goto_f1
    return-object v1
.end method

.method public blacklist recordLastFrameCapacity(I)V
    .registers 4
    .param p1, "capacity"    # I

    .line 879
    if-gtz p1, :cond_3

    .line 880
    return-void

    .line 882
    :cond_3
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mLatestFrameCapacity:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_12

    .line 883
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mLatestFrameCapacity:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 885
    :cond_12
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mLatestFrameCapacity:Ljava/util/LinkedList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 886
    return-void
.end method

.method public blacklist registerActivityListener(Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;)V
    .registers 3
    .param p1, "changeListener"    # Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    .line 305
    if-nez p1, :cond_3

    .line 306
    return-void

    .line 308
    :cond_3
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityChangeListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 309
    return-void
.end method

.method public blacklist setBufferQueue(Landroid/graphics/BLASTBufferQueue;)V
    .registers 5
    .param p1, "blastBufferQueue"    # Landroid/graphics/BLASTBufferQueue;

    .line 745
    move-object v0, p1

    .line 746
    .local v0, "queue":Landroid/graphics/BLASTBufferQueue;
    if-nez v0, :cond_4

    .line 747
    return-void

    .line 749
    :cond_4
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakBlastBufferQueue:Ljava/lang/ref/WeakReference;

    .line 750
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_27

    .line 751
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "add new bufferqueue = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ActivityInfo"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 753
    :cond_27
    return-void
.end method

.method public blacklist setContext(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 182
    if-nez p1, :cond_3

    .line 183
    return-void

    .line 186
    :cond_3
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityContext:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_12

    .line 187
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityContext:Ljava/lang/ref/WeakReference;

    .line 188
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->initialBasicInfo(Landroid/content/Context;)V

    goto :goto_2d

    .line 189
    :cond_12
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 190
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 191
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->activityContext:Ljava/lang/ref/WeakReference;

    .line 192
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->initialBasicInfo(Landroid/content/Context;)V

    .line 194
    :cond_2d
    :goto_2d
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->notifyActivityUpdate(Landroid/content/Context;)V

    .line 195
    return-void
.end method

.method public blacklist setRenderThreadTid(I)V
    .registers 2
    .param p1, "renderThreadTid"    # I

    .line 284
    iput p1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderThreadTid:I

    .line 285
    return-void
.end method

.method public blacklist setThreadedRenderer(Landroid/view/ThreadedRenderer;)V
    .registers 9
    .param p1, "threadedRenderer"    # Landroid/view/ThreadedRenderer;

    .line 763
    move-object v0, p1

    .line 764
    .local v0, "render":Landroid/view/ThreadedRenderer;
    if-nez v0, :cond_4

    .line 765
    return-void

    .line 768
    :cond_4
    sget-object v1, Lcom/mediatek/boostfwk/info/ActivityInfo;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 769
    :try_start_7
    iget-object v2, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRenderArray:Landroid/util/SparseArray;

    if-nez v2, :cond_12

    .line 770
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRenderArray:Landroid/util/SparseArray;

    .line 773
    :cond_12
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    .line 774
    .local v2, "index":I
    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRenderArray:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->contains(I)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 776
    monitor-exit v1

    return-void

    .line 779
    :cond_20
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 781
    .local v3, "weakThreadedRender":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/ThreadedRenderer;>;"
    iget-object v4, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWeakThreadedRenderArray:Landroid/util/SparseArray;

    invoke-virtual {v4, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 782
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_46

    .line 783
    const-string v4, "ActivityInfo"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "add new render = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 785
    .end local v2    # "index":I
    .end local v3    # "weakThreadedRender":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/ThreadedRenderer;>;"
    :cond_46
    monitor-exit v1

    .line 786
    return-void

    .line 785
    :catchall_48
    move-exception v2

    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_7 .. :try_end_4a} :catchall_48

    throw v2
.end method

.method public blacklist tryUpdateWebViewRenderPid()V
    .registers 15

    .line 598
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const-string v1, "ActivityInfo"

    if-eqz v0, :cond_b

    .line 599
    const-string v0, "tryUpdateWebViewRenderPid"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 602
    :cond_b
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderInfoArray:Landroid/util/SparseArray;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 603
    .local v0, "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    if-nez v0, :cond_1d

    .line 604
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v3

    goto :goto_20

    .line 606
    :cond_1d
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 609
    :goto_20
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 610
    .local v3, "context":Landroid/content/Context;
    if-eqz v3, :cond_99

    .line 611
    nop

    .line 612
    const-string v4, "activity"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager;

    .line 613
    .local v4, "activityManager":Landroid/app/ActivityManager;
    const/4 v5, -0x1

    if-nez v4, :cond_35

    .line 614
    iput v5, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    .line 615
    return-void

    .line 618
    :cond_35
    nop

    .line 619
    invoke-virtual {v4}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v6

    .line 620
    .local v6, "processInfos":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    if-nez v6, :cond_3f

    .line 621
    iput v5, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mWebviewRenderPid:I

    .line 622
    return-void

    .line 625
    :cond_3f
    sget-object v5, Lcom/mediatek/boostfwk/utils/TasksUtil;->BLINK_WEBVIEW_PROCESS:[Ljava/lang/String;

    array-length v5, v5

    .line 626
    .local v5, "l":I
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_46
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_94

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 627
    .local v8, "p":Landroid/app/ActivityManager$RunningAppProcessInfo;
    iget-object v9, v8, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 628
    .local v9, "pName":Ljava/lang/String;
    if-nez v9, :cond_57

    .line 629
    goto :goto_46

    .line 631
    :cond_57
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_58
    if-ge v10, v5, :cond_93

    .line 632
    sget-object v11, Lcom/mediatek/boostfwk/utils/TasksUtil;->BLINK_WEBVIEW_PROCESS:[Ljava/lang/String;

    aget-object v11, v11, v10

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_90

    .line 633
    new-instance v11, Lcom/mediatek/boostfwk/info/RenderInfo;

    invoke-direct {v11}, Lcom/mediatek/boostfwk/info/RenderInfo;-><init>()V

    .line 634
    .local v11, "renderInfo":Lcom/mediatek/boostfwk/info/RenderInfo;
    const-string v12, "CrGpuMain"

    iput-object v12, v11, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    .line 635
    iget v12, v8, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    iput v12, v11, Lcom/mediatek/boostfwk/info/RenderInfo;->renderPid:I

    .line 636
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 637
    sget-boolean v12, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v12, :cond_90

    .line 638
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "findGPUProcessPid pid="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget v13, v11, Lcom/mediatek/boostfwk/info/RenderInfo;->renderPid:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 631
    .end local v11    # "renderInfo":Lcom/mediatek/boostfwk/info/RenderInfo;
    :cond_90
    add-int/lit8 v10, v10, 0x1

    goto :goto_58

    .line 642
    .end local v8    # "p":Landroid/app/ActivityManager$RunningAppProcessInfo;
    .end local v9    # "pName":Ljava/lang/String;
    .end local v10    # "i":I
    :cond_93
    goto :goto_46

    .line 643
    :cond_94
    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderInfoArray:Landroid/util/SparseArray;

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 645
    .end local v4    # "activityManager":Landroid/app/ActivityManager;
    .end local v5    # "l":I
    .end local v6    # "processInfos":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    :cond_99
    return-void
.end method

.method public blacklist updateFlutterRenderTaskInfo()V
    .registers 8

    .line 699
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderInfoArray:Landroid/util/SparseArray;

    monitor-enter v0

    .line 700
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 701
    .local v1, "renderTaskBuilder":Ljava/lang/StringBuilder;
    iget-object v2, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 702
    iget-object v2, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderList:Ljava/util/List;

    const-string v3, "1.ui"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 703
    const-string v2, "1.ui"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 704
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1a
    sget-object v3, Lcom/mediatek/boostfwk/utils/TasksUtil;->FLUTTER_RENDER_TASK:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_3c

    .line 705
    sget-object v3, Lcom/mediatek/boostfwk/utils/TasksUtil;->FLUTTER_RENDER_TASK:[Ljava/lang/String;

    aget-object v3, v3, v2

    .line 706
    .local v3, "renderString":Ljava/lang/String;
    iget-object v4, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_39

    .line 707
    iget-object v4, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 708
    const-string v4, ","

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 704
    .end local v3    # "renderString":Ljava/lang/String;
    :cond_39
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 713
    .end local v2    # "i":I
    :cond_3c
    iget-object v2, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mRenderInfoArray:Landroid/util/SparseArray;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 714
    .local v2, "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    if-eqz v2, :cond_7b

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_7b

    .line 715
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_52
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/boostfwk/info/RenderInfo;

    .line 716
    .local v4, "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/RenderInfo;->getRenderName()Ljava/lang/String;

    move-result-object v5

    .line 717
    .local v5, "renderName":Ljava/lang/String;
    if-eqz v5, :cond_7a

    iget-object v6, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderList:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7a

    .line 718
    iget-object v6, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderList:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 719
    const-string v6, ","

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 721
    .end local v4    # "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    .end local v5    # "renderName":Ljava/lang/String;
    :cond_7a
    goto :goto_52

    .line 723
    :cond_7b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderNameList:Ljava/lang/String;

    .line 725
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_af

    .line 726
    const-string v3, "ActivityInfo"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateFlutterRenderTaskInfo->"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderList:Ljava/util/List;

    .line 727
    invoke-interface {v5}, Ljava/util/List;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mFlutterRenderNameList->"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mFlutterRenderNameList:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 726
    invoke-static {v3, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 730
    .end local v1    # "renderTaskBuilder":Ljava/lang/StringBuilder;
    .end local v2    # "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    :cond_af
    monitor-exit v0

    .line 731
    return-void

    .line 730
    :catchall_b1
    move-exception v1

    monitor-exit v0
    :try_end_b3
    .catchall {:try_start_3 .. :try_end_b3} :catchall_b1

    throw v1
.end method

.method public blacklist updateSpecialPageTypeIfNecessary(ZI)I
    .registers 5
    .param p1, "isRunning"    # Z
    .param p2, "pageType"    # I

    .line 568
    if-eqz p1, :cond_8

    .line 569
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    or-int/2addr v0, p2

    iput v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    goto :goto_e

    .line 571
    :cond_8
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    not-int v1, p2

    and-int/2addr v0, v1

    iput v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 574
    :goto_e
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_16

    .line 575
    const/4 v0, 0x1

    iput v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    .line 578
    :cond_16
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_34

    .line 579
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSpecialPageTypeIfNecessary  mPageType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ActivityInfo"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 582
    :cond_34
    iget v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo;->mPageType:I

    return v0
.end method
