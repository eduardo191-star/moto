.class public Lcom/mediatek/view/ViewDebugManager;
.super Ljava/lang/Object;
.source "ViewDebugManager.java"


# static fields
.field public static blacklist DBG:Z = false

.field protected static blacklist DBG_TIMEOUT_VALUE:I = 0x0

.field public static blacklist DBG_TRANSP:Z = false

.field public static blacklist DEBUG_CHOREOGRAPHER_FRAMES:Z = false

.field public static blacklist DEBUG_CHOREOGRAPHER_JANK:Z = false

.field public static blacklist DEBUG_CONFIGURATION:Z = false

.field public static blacklist DEBUG_DIALOG:Z = false

.field public static blacklist DEBUG_DRAW:Z = false

.field public static final blacklist DEBUG_ENG:Z

.field public static blacklist DEBUG_FOCUS:Z = false

.field public static blacklist DEBUG_FPS:Z = false

.field public static blacklist DEBUG_HWUI:Z = false

.field public static blacklist DEBUG_IME_ANR:Z = false

.field public static blacklist DEBUG_IMF:Z = false

.field public static blacklist DEBUG_INPUT:Z = false

.field public static blacklist DEBUG_INPUT_RESIZE:Z = false

.field public static blacklist DEBUG_INPUT_STAGES:Z = false

.field public static blacklist DEBUG_INVALIDATE:Z = false

.field public static blacklist DEBUG_KEEP_SCREEN_ON:Z = false

.field public static blacklist DEBUG_KEY:Z = false

.field public static blacklist DEBUG_LAYOUT:Z = false

.field public static blacklist DEBUG_LIFECYCLE:Z = false

.field public static blacklist DEBUG_MET_TRACE:Z = false

.field public static blacklist DEBUG_MOTION:Z = false

.field public static blacklist DEBUG_ORIENTATION:Z = false

.field public static blacklist DEBUG_REQUESTLAYOUT:Z = false

.field public static blacklist DEBUG_SCHEDULETRAVERSALS:Z = false

.field public static blacklist DEBUG_SYSTRACE_DRAW:Z = false

.field public static blacklist DEBUG_SYSTRACE_LAYOUT:Z = false

.field public static blacklist DEBUG_SYSTRACE_MEASURE:Z = false

.field public static blacklist DEBUG_TOUCH:Z = false

.field public static blacklist DEBUG_TOUCHMODE:Z = false

.field public static blacklist DEBUG_TRACKBALL:Z = false

.field public static blacklist DEBUG_USER:Z = false

.field public static final blacklist DEBUG_USERDEBUG:Z

.field public static final blacklist INPUT_DISPATCH_STATE_DELIVER_EVENT:Ljava/lang/String; = "4: Deliver input event"

.field public static final blacklist INPUT_DISPATCH_STATE_EARLY_POST_IME_STAGE:Ljava/lang/String; = "8: Early post IME stage"

.field public static final blacklist INPUT_DISPATCH_STATE_ENQUEUE_EVENT:Ljava/lang/String; = "2: Enqueue input event"

.field public static final blacklist INPUT_DISPATCH_STATE_FINISHED:Ljava/lang/String; = "0: Finish handle input event"

.field public static final blacklist INPUT_DISPATCH_STATE_IME_STAGE:Ljava/lang/String; = "7: IME stage"

.field public static final blacklist INPUT_DISPATCH_STATE_NATIVE_POST_IME_STAGE:Ljava/lang/String; = "9: Native post IME stage"

.field public static final blacklist INPUT_DISPATCH_STATE_NATIVE_PRE_IME_STAGE:Ljava/lang/String; = "5: Native pre IME stage"

.field public static final blacklist INPUT_DISPATCH_STATE_PROCESS_EVENT:Ljava/lang/String; = "3 1: Process input event"

.field public static final blacklist INPUT_DISPATCH_STATE_SCHEDULE_EVENT:Ljava/lang/String; = "3 2: Schedule process input event"

.field public static final blacklist INPUT_DISPATCH_STATE_STARTED:Ljava/lang/String; = "1: Start event from input"

.field public static final blacklist INPUT_DISPATCH_STATE_SYNTHETC_INPUT_STAGE:Ljava/lang/String; = "11: Synthetic input stage"

.field public static final blacklist INPUT_DISPATCH_STATE_VIEW_POST_IME_STAGE:Ljava/lang/String; = "10: View Post IME stage"

.field public static final blacklist INPUT_DISPATCH_STATE_VIEW_PRE_IME_STAGE:Ljava/lang/String; = "6: View pre IME stage"

.field public static blacklist LOCAL_LOGV:Z

.field private static blacklist lock:Ljava/lang/Object;

.field public static blacklist msyncPackageName:Ljava/lang/String;

.field private static blacklist sInstance:Lcom/mediatek/view/ViewDebugManager;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 51
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/view/ViewDebugManager;->lock:Ljava/lang/Object;

    .line 52
    const-string v0, "debug.choreographer.janklog"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_CHOREOGRAPHER_JANK:Z

    .line 54
    const-string v0, "debug.choreographer.frameslog"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_CHOREOGRAPHER_FRAMES:Z

    .line 56
    const-string v0, "eng"

    sget-object v2, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_ENG:Z

    .line 57
    const-string v0, "userdebug"

    sget-object v2, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_USERDEBUG:Z

    .line 58
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_USER:Z

    .line 59
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DBG:Z

    .line 60
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->LOCAL_LOGV:Z

    .line 61
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_DRAW:Z

    .line 62
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_LAYOUT:Z

    .line 63
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_DIALOG:Z

    .line 64
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_INPUT_RESIZE:Z

    .line 65
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_ORIENTATION:Z

    .line 66
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_TRACKBALL:Z

    .line 67
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_IMF:Z

    .line 68
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_CONFIGURATION:Z

    .line 69
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_FPS:Z

    .line 70
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_INPUT_STAGES:Z

    .line 71
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_KEEP_SCREEN_ON:Z

    .line 72
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_HWUI:Z

    .line 73
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_INPUT:Z

    .line 74
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_KEY:Z

    .line 75
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_MOTION:Z

    .line 76
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_IME_ANR:Z

    .line 77
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_LIFECYCLE:Z

    .line 78
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_REQUESTLAYOUT:Z

    .line 79
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_INVALIDATE:Z

    .line 80
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_SCHEDULETRAVERSALS:Z

    .line 81
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_TOUCHMODE:Z

    .line 82
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_TOUCH:Z

    .line 83
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_FOCUS:Z

    .line 84
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_SYSTRACE_MEASURE:Z

    .line 85
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_SYSTRACE_LAYOUT:Z

    .line 86
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_SYSTRACE_DRAW:Z

    .line 87
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DEBUG_MET_TRACE:Z

    .line 88
    sput-boolean v1, Lcom/mediatek/view/ViewDebugManager;->DBG_TRANSP:Z

    .line 89
    const/16 v0, 0x190

    sput v0, Lcom/mediatek/view/ViewDebugManager;->DBG_TIMEOUT_VALUE:I

    .line 110
    const-string v0, "debug.mediatek.msync_package_name"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/view/ViewDebugManager;->msyncPackageName:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/view/ViewDebugManager;
    .registers 5

    .line 114
    sget-object v0, Lcom/mediatek/view/ViewDebugManager;->sInstance:Lcom/mediatek/view/ViewDebugManager;

    if-nez v0, :cond_32

    .line 115
    sget-object v0, Lcom/mediatek/view/ViewDebugManager;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 116
    :try_start_7
    sget-object v1, Lcom/mediatek/view/ViewDebugManager;->sInstance:Lcom/mediatek/view/ViewDebugManager;

    if-nez v1, :cond_2d

    .line 117
    const-string v1, "com.mediatek.view.impl.ViewDebugManagerImpl"
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_2f

    .line 118
    .local v1, "className":Ljava/lang/String;
    const/4 v2, 0x0

    .line 120
    .local v2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_e
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    move-object v2, v3

    .line 121
    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 122
    .local v4, "constructor":Ljava/lang/reflect/Constructor;
    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/view/ViewDebugManager;

    sput-object v3, Lcom/mediatek/view/ViewDebugManager;->sInstance:Lcom/mediatek/view/ViewDebugManager;
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_24} :catch_25
    .catchall {:try_start_e .. :try_end_24} :catchall_2f

    .line 125
    .end local v4    # "constructor":Ljava/lang/reflect/Constructor;
    goto :goto_2d

    .line 123
    :catch_25
    move-exception v3

    .line 124
    .local v3, "e":Ljava/lang/Exception;
    :try_start_26
    new-instance v4, Lcom/mediatek/view/ViewDebugManager;

    invoke-direct {v4}, Lcom/mediatek/view/ViewDebugManager;-><init>()V

    sput-object v4, Lcom/mediatek/view/ViewDebugManager;->sInstance:Lcom/mediatek/view/ViewDebugManager;

    .line 127
    .end local v1    # "className":Ljava/lang/String;
    .end local v2    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_2d
    :goto_2d
    monitor-exit v0

    goto :goto_32

    :catchall_2f
    move-exception v1

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_26 .. :try_end_31} :catchall_2f

    throw v1

    .line 129
    :cond_32
    :goto_32
    sget-object v0, Lcom/mediatek/view/ViewDebugManager;->sInstance:Lcom/mediatek/view/ViewDebugManager;

    return-object v0
.end method


# virtual methods
.method public blacklist debugEventHandled(Landroid/view/View;Landroid/view/InputEvent;Ljava/lang/String;)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/InputEvent;
    .param p3, "handler"    # Ljava/lang/String;

    .line 133
    return-void
.end method

.method public blacklist debugForceHWDraw(Z)Z
    .registers 2
    .param p1, "hwDraw"    # Z

    .line 156
    return p1
.end method

.method public blacklist debugForceHWLayer(I)I
    .registers 2
    .param p1, "hwLayer"    # I

    .line 157
    return p1
.end method

.method public blacklist debugInputDispatchState(Landroid/view/InputEvent;Ljava/lang/String;)V
    .registers 3
    .param p1, "event"    # Landroid/view/InputEvent;
    .param p2, "state"    # Ljava/lang/String;

    .line 155
    return-void
.end method

.method public blacklist debugInputEventFinished(Ljava/lang/String;ZLandroid/view/InputEvent;Landroid/view/ViewRootImpl;)V
    .registers 5
    .param p1, "logTag"    # Ljava/lang/String;
    .param p2, "handled"    # Z
    .param p3, "event"    # Landroid/view/InputEvent;
    .param p4, "root"    # Landroid/view/ViewRootImpl;

    .line 152
    return-void
.end method

.method public blacklist debugInputEventStart(Landroid/view/InputEvent;)V
    .registers 2
    .param p1, "event"    # Landroid/view/InputEvent;

    .line 150
    return-void
.end method

.method public blacklist debugInputStageDeliverd(Ljava/lang/Object;J)V
    .registers 4
    .param p1, "stage"    # Ljava/lang/Object;
    .param p2, "time"    # J

    .line 149
    return-void
.end method

.method public blacklist debugKeyDispatch(Landroid/view/View;Landroid/view/KeyEvent;)V
    .registers 3
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/KeyEvent;

    .line 132
    return-void
.end method

.method public blacklist debugOnDrawDone(Landroid/view/View;J)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "start"    # J

    .line 136
    return-void
.end method

.method public blacklist debugOnLayoutEnd(Landroid/view/View;J)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "logTime"    # J

    .line 140
    return-void
.end method

.method public blacklist debugOnMeasureEnd(Landroid/view/View;J)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "logTime"    # J

    .line 139
    return-void
.end method

.method public blacklist debugOnMeasureStart(Landroid/view/View;IIII)J
    .registers 8
    .param p1, "v"    # Landroid/view/View;
    .param p2, "widthMeasureSpec"    # I
    .param p3, "heightMeasureSpec"    # I
    .param p4, "oldWidthMeasureSpec"    # I
    .param p5, "oldHeightMeasureSpec"    # I

    .line 138
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public blacklist debugTouchDispatched(Landroid/view/View;Landroid/view/MotionEvent;)V
    .registers 3
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .line 134
    return-void
.end method

.method public blacklist debugTraveralDone(Ljava/lang/Object;Ljava/lang/Object;ZLandroid/view/ViewRootImpl;ZZLjava/lang/String;)V
    .registers 8
    .param p1, "attachInfo"    # Ljava/lang/Object;
    .param p2, "threadRender"    # Ljava/lang/Object;
    .param p3, "hwuiEnabled"    # Z
    .param p4, "root"    # Landroid/view/ViewRootImpl;
    .param p5, "visable"    # Z
    .param p6, "cancelDraw"    # Z
    .param p7, "logTag"    # Ljava/lang/String;

    .line 154
    return-void
.end method

.method public blacklist debugViewGroupChildMeasure(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;II)V
    .registers 6
    .param p1, "child"    # Landroid/view/View;
    .param p2, "parent"    # Landroid/view/View;
    .param p3, "lp"    # Landroid/view/ViewGroup$LayoutParams;
    .param p4, "widthUsed"    # I
    .param p5, "heightUsed"    # I

    .line 145
    return-void
.end method

.method public blacklist debugViewGroupChildMeasure(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$MarginLayoutParams;II)V
    .registers 6
    .param p1, "child"    # Landroid/view/View;
    .param p2, "parent"    # Landroid/view/View;
    .param p3, "lp"    # Landroid/view/ViewGroup$MarginLayoutParams;
    .param p4, "widthUsed"    # I
    .param p5, "heightUsed"    # I

    .line 143
    return-void
.end method

.method public blacklist debugViewRemoved(Landroid/view/View;Landroid/view/ViewGroup;Ljava/lang/Thread;)V
    .registers 4
    .param p1, "child"    # Landroid/view/View;
    .param p2, "parent"    # Landroid/view/ViewGroup;
    .param p3, "rootThread"    # Ljava/lang/Thread;

    .line 141
    return-void
.end method

.method public blacklist debugViewRootConstruct(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/view/ViewRootImpl;)V
    .registers 7
    .param p1, "logTag"    # Ljava/lang/String;
    .param p2, "context"    # Ljava/lang/Object;
    .param p3, "thread"    # Ljava/lang/Object;
    .param p4, "chorgrapher"    # Ljava/lang/Object;
    .param p5, "traversal"    # Ljava/lang/Object;
    .param p6, "root"    # Landroid/view/ViewRootImpl;

    .line 147
    return-void
.end method

.method public blacklist dumpInputDispatchingStatus(Ljava/lang/String;)V
    .registers 2
    .param p1, "logTag"    # Ljava/lang/String;

    .line 148
    return-void
.end method

.method public blacklist warningParentToNull(Landroid/view/View;)V
    .registers 2
    .param p1, "v"    # Landroid/view/View;

    .line 135
    return-void
.end method
