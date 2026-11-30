.class Landroid/view/SurfaceView$1;
.super Landroid/view/ISurfaceControlViewHostParent$Stub;
.source "SurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/view/SurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/view/SurfaceView;


# direct methods
.method public static synthetic blacklist $r8$lambda$9kZHMt8v-IGqR7t6EJnQNMWJErU(Landroid/view/SurfaceView$1;Landroid/view/KeyEvent;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/SurfaceView$1;->lambda$forwardBackKeyToParent$1(Landroid/view/KeyEvent;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$pP6cVgT6LEqoMmUekzrBF02zPo4(Landroid/view/SurfaceView$1;)V
    .registers 1

    invoke-direct {p0}, Landroid/view/SurfaceView$1;->lambda$updateParams$0()V

    return-void
.end method

.method constructor blacklist <init>(Landroid/view/SurfaceView;)V
    .registers 2
    .param p1, "this$0"    # Landroid/view/SurfaceView;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 344
    iput-object p1, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    invoke-direct {p0}, Landroid/view/ISurfaceControlViewHostParent$Stub;-><init>()V

    return-void
.end method

.method private synthetic blacklist lambda$forwardBackKeyToParent$1(Landroid/view/KeyEvent;)V
    .registers 9
    .param p1, "keyEvent"    # Landroid/view/KeyEvent;

    .line 362
    iget-object v0, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_75

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_10

    goto :goto_75

    .line 365
    :cond_10
    iget-object v0, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 366
    .local v0, "vri":Landroid/view/ViewRootImpl;
    if-nez v0, :cond_19

    .line 367
    return-void

    .line 369
    :cond_19
    iget-object v1, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    iget-object v1, v1, Landroid/view/SurfaceView;->mContext:Landroid/content/Context;

    const-class v2, Landroid/hardware/input/InputManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/input/InputManager;

    .line 370
    .local v1, "inputManager":Landroid/hardware/input/InputManager;
    if-nez v1, :cond_28

    .line 371
    return-void

    .line 374
    :cond_28
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 375
    .local v2, "timeDiff":J
    const-wide/16 v4, 0x64

    cmp-long v4, v2, v4

    const-string v5, "SurfaceView"

    if-lez v4, :cond_56

    .line 376
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Ignore the input event that exceed the tolerance time, exceed "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "ms"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    return-void

    .line 380
    :cond_56
    invoke-virtual {v1, p1}, Landroid/hardware/input/InputManager;->verifyInputEvent(Landroid/view/InputEvent;)Landroid/view/VerifiedInputEvent;

    move-result-object v4

    if-nez v4, :cond_62

    .line 381
    const-string v4, "Received invalid input event"

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    return-void

    .line 385
    :cond_62
    const/4 v4, 0x1

    const/4 v5, 0x0

    :try_start_64
    invoke-virtual {v0, v4}, Landroid/view/ViewRootImpl;->processingBackKey(Z)V

    .line 386
    const/4 v6, 0x0

    invoke-virtual {v0, p1, v6, v5, v4}, Landroid/view/ViewRootImpl;->enqueueInputEvent(Landroid/view/InputEvent;Landroid/view/InputEventReceiver;IZ)V
    :try_end_6b
    .catchall {:try_start_64 .. :try_end_6b} :catchall_70

    .line 389
    invoke-virtual {v0, v5}, Landroid/view/ViewRootImpl;->processingBackKey(Z)V

    .line 390
    nop

    .line 391
    return-void

    .line 389
    :catchall_70
    move-exception v4

    invoke-virtual {v0, v5}, Landroid/view/ViewRootImpl;->processingBackKey(Z)V

    .line 390
    throw v4

    .line 363
    .end local v0    # "vri":Landroid/view/ViewRootImpl;
    .end local v1    # "inputManager":Landroid/hardware/input/InputManager;
    .end local v2    # "timeDiff":J
    :cond_75
    :goto_75
    return-void
.end method

.method private synthetic blacklist lambda$updateParams$0()V
    .registers 3

    .line 352
    iget-object v0, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    iget-object v0, v0, Landroid/view/SurfaceView;->mParent:Landroid/view/ViewParent;

    if-eqz v0, :cond_f

    .line 353
    iget-object v0, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    iget-object v0, v0, Landroid/view/SurfaceView;->mParent:Landroid/view/ViewParent;

    iget-object v1, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->recomputeViewAttributes(Landroid/view/View;)V

    .line 355
    :cond_f
    return-void
.end method


# virtual methods
.method public blacklist forwardBackKeyToParent(Landroid/view/KeyEvent;)V
    .registers 4
    .param p1, "keyEvent"    # Landroid/view/KeyEvent;

    .line 361
    iget-object v0, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    new-instance v1, Landroid/view/SurfaceView$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Landroid/view/SurfaceView$1$$ExternalSyntheticLambda1;-><init>(Landroid/view/SurfaceView$1;Landroid/view/KeyEvent;)V

    invoke-static {v0, v1}, Landroid/view/SurfaceView;->-$$Nest$mrunOnUiThread(Landroid/view/SurfaceView;Ljava/lang/Runnable;)V

    .line 392
    return-void
.end method

.method public blacklist updateParams([Landroid/view/WindowManager$LayoutParams;)V
    .registers 4
    .param p1, "childAttrs"    # [Landroid/view/WindowManager$LayoutParams;

    .line 347
    iget-object v0, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    invoke-static {v0}, Landroid/view/SurfaceView;->-$$Nest$fgetmEmbeddedWindowParams(Landroid/view/SurfaceView;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 348
    iget-object v0, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    invoke-static {v0}, Landroid/view/SurfaceView;->-$$Nest$fgetmEmbeddedWindowParams(Landroid/view/SurfaceView;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object v0

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->addAll(Ljava/util/Collection;)Z

    .line 350
    iget-object v0, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 351
    iget-object v0, p0, Landroid/view/SurfaceView$1;->this$0:Landroid/view/SurfaceView;

    new-instance v1, Landroid/view/SurfaceView$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/view/SurfaceView$1$$ExternalSyntheticLambda0;-><init>(Landroid/view/SurfaceView$1;)V

    invoke-static {v0, v1}, Landroid/view/SurfaceView;->-$$Nest$mrunOnUiThread(Landroid/view/SurfaceView;Ljava/lang/Runnable;)V

    .line 357
    :cond_28
    return-void
.end method
