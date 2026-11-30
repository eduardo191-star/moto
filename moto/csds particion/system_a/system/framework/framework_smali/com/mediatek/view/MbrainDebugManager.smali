.class public Lcom/mediatek/view/MbrainDebugManager;
.super Ljava/lang/Object;
.source "MbrainDebugManager.java"


# static fields
.field public static blacklist DEBUG_T2:Z

.field private static blacklist lock:Ljava/lang/Object;

.field private static blacklist sInstance:Lcom/mediatek/view/MbrainDebugManager;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/view/MbrainDebugManager;->lock:Ljava/lang/Object;

    .line 47
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/view/MbrainDebugManager;->DEBUG_T2:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/view/MbrainDebugManager;
    .registers 5

    .line 50
    sget-object v0, Lcom/mediatek/view/MbrainDebugManager;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 51
    :try_start_3
    sget-object v1, Lcom/mediatek/view/MbrainDebugManager;->sInstance:Lcom/mediatek/view/MbrainDebugManager;

    if-nez v1, :cond_29

    .line 52
    const-string v1, "com.mediatek.view.impl.MbrainDebugManagerImpl"
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_2d

    .line 53
    .local v1, "className":Ljava/lang/String;
    const/4 v2, 0x0

    .line 55
    .local v2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_a
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    move-object v2, v3

    .line 56
    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 57
    .local v4, "constructor":Ljava/lang/reflect/Constructor;
    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/view/MbrainDebugManager;

    sput-object v3, Lcom/mediatek/view/MbrainDebugManager;->sInstance:Lcom/mediatek/view/MbrainDebugManager;
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_20} :catch_21
    .catchall {:try_start_a .. :try_end_20} :catchall_2d

    .line 60
    .end local v4    # "constructor":Ljava/lang/reflect/Constructor;
    goto :goto_29

    .line 58
    :catch_21
    move-exception v3

    .line 59
    .local v3, "e":Ljava/lang/Exception;
    :try_start_22
    new-instance v4, Lcom/mediatek/view/MbrainDebugManager;

    invoke-direct {v4}, Lcom/mediatek/view/MbrainDebugManager;-><init>()V

    sput-object v4, Lcom/mediatek/view/MbrainDebugManager;->sInstance:Lcom/mediatek/view/MbrainDebugManager;

    .line 62
    .end local v1    # "className":Ljava/lang/String;
    .end local v2    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_29
    :goto_29
    sget-object v1, Lcom/mediatek/view/MbrainDebugManager;->sInstance:Lcom/mediatek/view/MbrainDebugManager;

    monitor-exit v0

    return-object v1

    .line 63
    :catchall_2d
    move-exception v1

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_22 .. :try_end_2f} :catchall_2d

    throw v1
.end method


# virtual methods
.method public blacklist onDeliverInputEventEnd(Landroid/view/MotionEvent;)V
    .registers 2
    .param p1, "motionEvent"    # Landroid/view/MotionEvent;

    .line 66
    return-void
.end method

.method public blacklist onDeliverInputEventStart(Landroid/view/MotionEvent;)V
    .registers 2
    .param p1, "motionEvent"    # Landroid/view/MotionEvent;

    .line 65
    return-void
.end method

.method public blacklist onFrameEnd()V
    .registers 1

    .line 68
    return-void
.end method

.method public blacklist onFrameStart(J)V
    .registers 3
    .param p1, "frameTime"    # J

    .line 67
    return-void
.end method

.method public blacklist onInputFrameTime(J)V
    .registers 3
    .param p1, "frameTime"    # J

    .line 71
    return-void
.end method

.method public blacklist onInputVsync(JJI)V
    .registers 6
    .param p1, "vsyncFrameTime"    # J
    .param p3, "vsyncId"    # J
    .param p5, "reshRate"    # I

    .line 70
    return-void
.end method

.method public blacklist onPostInputCallTime()V
    .registers 1

    .line 69
    return-void
.end method

.method public blacklist setViewRootVisible(IZ)V
    .registers 3
    .param p1, "ViewRootImplTag"    # I
    .param p2, "visible"    # Z

    .line 72
    return-void
.end method
