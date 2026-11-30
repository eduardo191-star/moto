.class Lcom/android/server/wm/DragDropController;
.super Ljava/lang/Object;
.source "DragDropController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/DragDropController$DragHandler;
    }
.end annotation


# static fields
.field private static final A11Y_DRAG_TIMEOUT_DEFAULT_MS:I = 0xea60

.field private static final DRAG_SHADOW_ALPHA_TRANSPARENT:F = 0.7071f

.field static final DRAG_TIMEOUT_MS:J = 0x1388L

.field static final MSG_ANIMATION_END:I = 0x2

.field static final MSG_DRAG_END_TIMEOUT:I = 0x0

.field static final MSG_REMOVE_DRAG_SURFACE_TIMEOUT:I = 0x3

.field static final MSG_TEAR_DOWN_DRAG_AND_DROP_INPUT:I = 0x1

.field static final MSG_UNHANDLED_DROP_LISTENER_TIMEOUT:I = 0x4


# instance fields
.field private mCallback:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mDragState:Lcom/android/server/wm/DragState;

.field private mGlobalDragListener:Landroid/window/IGlobalDragListener;

.field private final mGlobalDragListenerDeathRecipient:Landroid/os/IBinder$DeathRecipient;

.field private final mHandler:Landroid/os/Handler;

.field private mService:Lcom/android/server/wm/WindowManagerService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDragState(Lcom/android/server/wm/DragDropController;)Lcom/android/server/wm/DragState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmService(Lcom/android/server/wm/DragDropController;)Lcom/android/server/wm/WindowManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/wm/WindowManagerService;Landroid/os/Looper;)V
    .registers 5
    .param p1, "service"    # Lcom/android/server/wm/WindowManagerService;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    new-instance v0, Lcom/android/server/wm/DragDropController$1;

    invoke-direct {v0, p0}, Lcom/android/server/wm/DragDropController$1;-><init>(Lcom/android/server/wm/DragDropController;)V

    iput-object v0, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListenerDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 105
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v1, Lcom/android/server/wm/DragDropController$2;

    invoke-direct {v1, p0}, Lcom/android/server/wm/DragDropController$2;-><init>(Lcom/android/server/wm/DragDropController;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    .line 109
    iput-object p1, p0, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    .line 110
    new-instance v0, Lcom/android/server/wm/DragDropController$DragHandler;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/wm/DragDropController$DragHandler;-><init>(Lcom/android/server/wm/DragDropController;Lcom/android/server/wm/WindowManagerService;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/wm/DragDropController;->mHandler:Landroid/os/Handler;

    .line 111
    return-void
.end method


# virtual methods
.method cancelDragAndDrop(Landroid/os/IBinder;Z)V
    .registers 6
    .param p1, "dragToken"    # Landroid/os/IBinder;
    .param p2, "skipAnimation"    # Z

    .line 433
    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_DRAG:Z

    if-eqz v0, :cond_b

    .line 434
    const-string v0, "WindowManager"

    const-string v1, "cancelDragAndDrop"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    :cond_b
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0, p1}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->preCancelDragAndDrop(Landroid/os/IBinder;)V

    .line 439
    :try_start_16
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_43

    .line 440
    :try_start_1e
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    if-eqz v1, :cond_56

    .line 445
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget-object v1, v1, Lcom/android/server/wm/DragState;->mToken:Landroid/os/IBinder;

    if-ne v1, p1, :cond_47

    .line 452
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/android/server/wm/DragState;->mDragResult:Z

    .line 453
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v1, p2}, Lcom/android/server/wm/DragState;->cancelDragLocked(Z)V

    .line 454
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_1e .. :try_end_33} :catchall_45

    :try_start_33
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_43

    .line 456
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postCancelDragAndDrop()V

    .line 457
    nop

    .line 458
    return-void

    .line 456
    :catchall_43
    move-exception v0

    goto :goto_6a

    .line 454
    :catchall_45
    move-exception v1

    goto :goto_65

    .line 446
    :cond_47
    :try_start_47
    const-string v1, "WindowManager"

    const-string v2, "cancelDragAndDrop() does not match prepareDrag()"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "cancelDragAndDrop() does not match prepareDrag()"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "dragToken":Landroid/os/IBinder;
    .end local p2    # "skipAnimation":Z
    throw v1

    .line 441
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "dragToken":Landroid/os/IBinder;
    .restart local p2    # "skipAnimation":Z
    :cond_56
    const-string v1, "WindowManager"

    const-string v2, "cancelDragAndDrop() without prepareDrag()"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 442
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "cancelDragAndDrop() without prepareDrag()"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "dragToken":Landroid/os/IBinder;
    .end local p2    # "skipAnimation":Z
    throw v1

    .line 454
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "dragToken":Landroid/os/IBinder;
    .restart local p2    # "skipAnimation":Z
    :goto_65
    monitor-exit v0
    :try_end_66
    .catchall {:try_start_47 .. :try_end_66} :catchall_45

    :try_start_66
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "dragToken":Landroid/os/IBinder;
    .end local p2    # "skipAnimation":Z
    throw v1
    :try_end_6a
    .catchall {:try_start_66 .. :try_end_6a} :catchall_43

    .line 456
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "dragToken":Landroid/os/IBinder;
    .restart local p2    # "skipAnimation":Z
    :goto_6a
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v1}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postCancelDragAndDrop()V

    .line 457
    throw v0
.end method

.method dragDropActiveLocked()Z
    .registers 2

    .line 119
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v0}, Lcom/android/server/wm/DragState;->isClosing()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method dragRecipientEntered(Landroid/view/IWindow;)V
    .registers 4
    .param p1, "window"    # Landroid/view/IWindow;

    .line 481
    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_DRAG:Z

    if-eqz v0, :cond_1e

    .line 482
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Drag into new candidate view @ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Landroid/view/IWindow;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WindowManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    :cond_1e
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0, p1}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->dragRecipientEntered(Landroid/view/IWindow;)V

    .line 485
    return-void
.end method

.method dragRecipientExited(Landroid/view/IWindow;)V
    .registers 4
    .param p1, "window"    # Landroid/view/IWindow;

    .line 488
    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_DRAG:Z

    if-eqz v0, :cond_1e

    .line 489
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Drag from old candidate view @ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Landroid/view/IWindow;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WindowManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    :cond_1e
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0, p1}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->dragRecipientExited(Landroid/view/IWindow;)V

    .line 492
    return-void
.end method

.method dragSurfaceRelinquishedToDropTarget()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 124
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget-boolean v0, v0, Lcom/android/server/wm/DragState;->mRelinquishDragSurfaceToDropTarget:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method dropForAccessibility(Landroid/view/IWindow;FF)Z
    .registers 9
    .param p1, "window"    # Landroid/view/IWindow;
    .param p2, "x"    # F
    .param p3, "y"    # F

    .line 533
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 534
    :try_start_8
    invoke-virtual {p0}, Lcom/android/server/wm/DragDropController;->getAccessibilityManager()Landroid/view/accessibility/AccessibilityManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v1

    .line 535
    .local v1, "isA11yEnabled":Z
    invoke-virtual {p0}, Lcom/android/server/wm/DragDropController;->dragDropActiveLocked()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1e

    .line 536
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_1c

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return v3

    .line 548
    .end local v1    # "isA11yEnabled":Z
    :catchall_1c
    move-exception v1

    goto :goto_4e

    .line 538
    .restart local v1    # "isA11yEnabled":Z
    :cond_1e
    :try_start_1e
    iget-object v2, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v2}, Lcom/android/server/wm/DragState;->isAccessibilityDragDrop()Z

    move-result v2

    if-eqz v2, :cond_49

    if-eqz v1, :cond_49

    .line 539
    iget-object v2, p0, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, p1, v3}, Lcom/android/server/wm/WindowManagerService;->windowForClientLocked(Lcom/android/server/wm/Session;Landroid/view/IWindow;Z)Lcom/android/server/wm/WindowState;

    move-result-object v2

    .line 541
    .local v2, "winState":Lcom/android/server/wm/WindowState;
    iget-object v4, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v4, v2}, Lcom/android/server/wm/DragState;->isWindowNotified(Lcom/android/server/wm/WindowState;)Z

    move-result v4

    if-nez v4, :cond_3c

    .line 542
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_1e .. :try_end_38} :catchall_1c

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return v3

    .line 544
    :cond_3c
    :try_start_3c
    iget-object v3, v2, Lcom/android/server/wm/WindowState;->mInputChannelToken:Landroid/os/IBinder;

    .line 545
    .local v3, "token":Landroid/os/IBinder;
    iget-object v4, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v4, v3, p2, p3}, Lcom/android/server/wm/DragState;->reportDropWindowLock(Landroid/os/IBinder;FF)Z

    move-result v4

    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3c .. :try_end_45} :catchall_1c

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return v4

    .line 547
    .end local v2    # "winState":Lcom/android/server/wm/WindowState;
    .end local v3    # "token":Landroid/os/IBinder;
    :cond_49
    :try_start_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_1c

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return v3

    .line 548
    .end local v1    # "isA11yEnabled":Z
    :goto_4e
    :try_start_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_1c

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method getAccessibilityManager()Landroid/view/accessibility/AccessibilityManager;
    .registers 3

    .line 552
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    const-string v1, "accessibility"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    return-object v0
.end method

.method getHandler()Landroid/os/Handler;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method handleMotionEvent(ZFF)V
    .registers 6
    .param p1, "keepHandling"    # Z
    .param p2, "newX"    # F
    .param p3, "newY"    # F

    .line 468
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 469
    :try_start_8
    invoke-virtual {p0}, Lcom/android/server/wm/DragDropController;->dragDropActiveLocked()Z

    move-result v1

    if-nez v1, :cond_15

    .line 473
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_13

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 477
    :catchall_13
    move-exception v1

    goto :goto_1f

    .line 476
    :cond_15
    :try_start_15
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v1, p1, p2, p3}, Lcom/android/server/wm/DragState;->updateDragSurfaceLocked(ZFF)V

    .line 477
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_13

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .line 478
    return-void

    .line 477
    :goto_1f
    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_13

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method hasPendingUnhandledDropCallback()Z
    .registers 3

    .line 429
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    return v0
.end method

.method notifyUnhandledDrop(Landroid/view/DragEvent;Ljava/lang/String;)Z
    .registers 13
    .param p1, "dropEvent"    # Landroid/view/DragEvent;
    .param p2, "reason"    # Ljava/lang/String;

    .line 372
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget v0, v0, Lcom/android/server/wm/DragState;->mFlags:I

    and-int/lit16 v0, v0, 0x1100

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_c

    move v0, v1

    goto :goto_d

    :cond_c
    move v0, v2

    .line 374
    .local v0, "isLocalDrag":Z
    :goto_d
    iget-object v3, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget v3, v3, Lcom/android/server/wm/DragState;->mFlags:I

    and-int/lit16 v3, v3, 0x2000

    if-eqz v3, :cond_17

    move v3, v1

    goto :goto_18

    :cond_17
    move v3, v2

    .line 376
    .local v3, "shouldDelegateUnhandledDrag":Z
    :goto_18
    invoke-static {}, Lcom/android/window/flags/Flags;->delegateUnhandledDrags()Z

    move-result v4

    const-string v5, ")"

    const-string v6, "WindowManager"

    if-eqz v4, :cond_2a

    iget-object v4, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;

    if-eqz v4, :cond_2a

    if-eqz v3, :cond_2a

    if-eqz v0, :cond_2b

    :cond_2a
    goto :goto_6f

    .line 386
    :cond_2b
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    invoke-virtual {v4}, Ljava/util/Random;->nextInt()I

    move-result v4

    .line 387
    .local v4, "traceCookie":I
    const-wide/16 v7, 0x20

    const-string v9, "DragDropController#notifyUnhandledDrop"

    invoke-static {v7, v8, v9, v4}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 389
    sget-boolean v7, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_DRAG:Z

    if-eqz v7, :cond_56

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Sending DROP to unhandled listener ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    :cond_56
    const/4 v5, 0x0

    const-wide/16 v7, 0x1388

    const/4 v9, 0x4

    :try_start_5a
    invoke-virtual {p0, v9, v5, v7, v8}, Lcom/android/server/wm/DragDropController;->sendTimeoutMessage(ILjava/lang/Object;J)V

    .line 393
    iget-object v5, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;

    new-instance v7, Lcom/android/server/wm/DragDropController$3;

    invoke-direct {v7, p0, v4}, Lcom/android/server/wm/DragDropController$3;-><init>(Lcom/android/server/wm/DragDropController;I)V

    invoke-interface {v5, p1, v7}, Landroid/window/IGlobalDragListener;->onUnhandledDrop(Landroid/view/DragEvent;Landroid/window/IUnhandledDragCallback;)V
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_5a .. :try_end_67} :catch_68

    .line 404
    return v1

    .line 405
    :catch_68
    move-exception v1

    .line 406
    .local v1, "e":Landroid/os/RemoteException;
    const-string v5, "Failed to call global drag listener for unhandled drop"

    invoke-static {v6, v5, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 407
    return v2

    .line 382
    .end local v1    # "e":Landroid/os/RemoteException;
    .end local v4    # "traceCookie":I
    :goto_6f
    sget-boolean v1, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_DRAG:Z

    if-eqz v1, :cond_98

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Skipping unhandled listener (listener="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", flags="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget v4, v4, Lcom/android/server/wm/DragState;->mFlags:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    :cond_98
    return v2
.end method

.method onDragStateClosedLocked(Lcom/android/server/wm/DragState;)V
    .registers 4
    .param p1, "dragState"    # Lcom/android/server/wm/DragState;

    .line 514
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    if-eq v0, p1, :cond_c

    .line 515
    const-string v0, "WindowManager"

    const-string v1, "Unknown drag state is closed"

    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 516
    return-void

    .line 518
    :cond_c
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    .line 519
    return-void
.end method

.method onUnhandledDropCallback(Z)V
    .registers 5
    .param p1, "consumedByListener"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 417
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 419
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iput-boolean p1, v0, Lcom/android/server/wm/DragState;->mDragResult:Z

    .line 420
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iput-boolean p1, v0, Lcom/android/server/wm/DragState;->mRelinquishDragSurfaceToDropTarget:Z

    .line 421
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v0}, Lcom/android/server/wm/DragState;->closeLocked()V

    .line 422
    return-void
.end method

.method performDrag(IILandroid/view/IWindow;ILandroid/view/SurfaceControl;IIIFFFFLandroid/content/ClipData;)Landroid/os/IBinder;
    .registers 40
    .param p1, "callerPid"    # I
    .param p2, "callerUid"    # I
    .param p3, "window"    # Landroid/view/IWindow;
    .param p4, "flags"    # I
    .param p5, "surface"    # Landroid/view/SurfaceControl;
    .param p6, "touchSource"    # I
    .param p7, "touchDeviceId"    # I
    .param p8, "touchPointerId"    # I
    .param p9, "touchX"    # F
    .param p10, "touchY"    # F
    .param p11, "thumbCenterX"    # F
    .param p12, "thumbCenterY"    # F
    .param p13, "data"    # Landroid/content/ClipData;

    .line 158
    move-object/from16 v8, p0

    move-object/from16 v6, p3

    move/from16 v5, p4

    move-object/from16 v3, p5

    move/from16 v2, p9

    move/from16 v1, p10

    move/from16 v4, p11

    move/from16 v7, p12

    move-object/from16 v15, p13

    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_DRAG:Z

    if-eqz v0, :cond_6d

    .line 159
    const-string v0, "WindowManager"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "perform drag: win="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " surface="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " flags="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " data="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " touch("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v10, ") thumb center("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v10, ")"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 159
    invoke-static {v0, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    :cond_6d
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    move-object v14, v0

    .line 165
    .local v14, "dragToken":Landroid/os/IBinder;
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    move-object/from16 v10, p3

    move-object v11, v14

    move/from16 v12, p6

    move/from16 v13, p9

    move-object/from16 v18, v14

    .end local v14    # "dragToken":Landroid/os/IBinder;
    .local v18, "dragToken":Landroid/os/IBinder;
    move/from16 v14, p10

    move/from16 v15, p11

    move/from16 v16, p12

    move-object/from16 v17, p13

    invoke-interface/range {v9 .. v17}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->prePerformDrag(Landroid/view/IWindow;Landroid/os/IBinder;IFFFFLandroid/content/ClipData;)Z

    move-result v9

    .line 168
    .local v9, "callbackResult":Z
    const/4 v10, 0x0

    .line 169
    .local v10, "displayContent":Lcom/android/server/wm/DisplayContent;
    const/4 v11, 0x0

    .line 170
    .local v11, "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    :try_start_93
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v12, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v12
    :try_end_9b
    .catchall {:try_start_93 .. :try_end_9b} :catchall_4ab

    .line 172
    const/4 v13, 0x0

    if-nez v9, :cond_f8

    .line 173
    :try_start_9e
    const-string v0, "WindowManager"

    const-string v14, "IDragDropCallback rejects the performDrag request"

    invoke-static {v0, v14}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a5
    .catchall {:try_start_9e .. :try_end_a5} :catchall_e9

    .line 174
    nop

    .line 239
    if-eqz v3, :cond_d9

    .line 240
    :try_start_a8
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mTransactionFactory:Ljava/util/function/Supplier;

    .line 241
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl$Transaction;
    :try_end_b2
    .catchall {:try_start_a8 .. :try_end_b2} :catchall_bd

    move-object v14, v0

    .line 242
    .local v14, "transaction":Landroid/view/SurfaceControl$Transaction;
    :try_start_b3
    invoke-virtual {v14, v3}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 243
    invoke-virtual {v14}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_b9
    .catchall {:try_start_b3 .. :try_end_b9} :catchall_ca

    .line 244
    :try_start_b9
    invoke-virtual {v14}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_bc
    .catchall {:try_start_b9 .. :try_end_bc} :catchall_bd

    goto :goto_d9

    .line 247
    .end local v14    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :catchall_bd
    move-exception v0

    move v14, v2

    move-object v2, v6

    move/from16 v19, v9

    move-object/from16 v5, v18

    move/from16 v6, p6

    move v9, v1

    move-object v1, v3

    goto/16 :goto_4a2

    .line 240
    .restart local v14    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :catchall_ca
    move-exception v0

    move-object v13, v0

    if-eqz v14, :cond_d7

    :try_start_ce
    invoke-virtual {v14}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_d1
    .catchall {:try_start_ce .. :try_end_d1} :catchall_d2

    goto :goto_d7

    :catchall_d2
    move-exception v0

    move-object v15, v0

    :try_start_d4
    invoke-virtual {v13, v15}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d7
    :goto_d7
    nop

    .end local v9    # "callbackResult":Z
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .end local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local v18    # "dragToken":Landroid/os/IBinder;
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "callerPid":I
    .end local p2    # "callerUid":I
    .end local p3    # "window":Landroid/view/IWindow;
    .end local p4    # "flags":I
    .end local p5    # "surface":Landroid/view/SurfaceControl;
    .end local p6    # "touchSource":I
    .end local p7    # "touchDeviceId":I
    .end local p8    # "touchPointerId":I
    .end local p9    # "touchX":F
    .end local p10    # "touchY":F
    .end local p11    # "thumbCenterX":F
    .end local p12    # "thumbCenterY":F
    .end local p13    # "data":Landroid/content/ClipData;
    throw v13

    .end local v14    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v9    # "callbackResult":Z
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .restart local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v18    # "dragToken":Landroid/os/IBinder;
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "callerPid":I
    .restart local p2    # "callerUid":I
    .restart local p3    # "window":Landroid/view/IWindow;
    .restart local p4    # "flags":I
    .restart local p5    # "surface":Landroid/view/SurfaceControl;
    .restart local p6    # "touchSource":I
    .restart local p7    # "touchDeviceId":I
    .restart local p8    # "touchPointerId":I
    .restart local p9    # "touchX":F
    .restart local p10    # "touchY":F
    .restart local p11    # "thumbCenterX":F
    .restart local p12    # "thumbCenterY":F
    .restart local p13    # "data":Landroid/content/ClipData;
    :cond_d9
    :goto_d9
    monitor-exit v12
    :try_end_da
    .catchall {:try_start_d4 .. :try_end_da} :catchall_bd

    .line 294
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postPerformDrag()V

    .line 174
    return-object v13

    .line 239
    :catchall_e9
    move-exception v0

    move v14, v2

    move-object v2, v6

    move/from16 v19, v9

    move-object/from16 v20, v11

    move-object/from16 v5, v18

    move/from16 v6, p6

    move v9, v1

    move-object v1, v3

    goto/16 :goto_477

    .line 177
    :cond_f8
    :try_start_f8
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/wm/DragDropController;->dragDropActiveLocked()Z

    move-result v0
    :try_end_fc
    .catchall {:try_start_f8 .. :try_end_fc} :catchall_468

    if-eqz v0, :cond_13b

    .line 178
    :try_start_fe
    const-string v0, "WindowManager"

    const-string v14, "Drag already in progress"

    invoke-static {v0, v14}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_105
    .catchall {:try_start_fe .. :try_end_105} :catchall_e9

    .line 179
    nop

    .line 239
    if-eqz v3, :cond_12b

    .line 240
    :try_start_108
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mTransactionFactory:Ljava/util/function/Supplier;

    .line 241
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl$Transaction;
    :try_end_112
    .catchall {:try_start_108 .. :try_end_112} :catchall_bd

    move-object v14, v0

    .line 242
    .restart local v14    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :try_start_113
    invoke-virtual {v14, v3}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 243
    invoke-virtual {v14}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_119
    .catchall {:try_start_113 .. :try_end_119} :catchall_11d

    .line 244
    :try_start_119
    invoke-virtual {v14}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_11c
    .catchall {:try_start_119 .. :try_end_11c} :catchall_bd

    goto :goto_12b

    .line 240
    :catchall_11d
    move-exception v0

    move-object v13, v0

    if-eqz v14, :cond_d7

    :try_start_121
    invoke-virtual {v14}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_124
    .catchall {:try_start_121 .. :try_end_124} :catchall_125

    goto :goto_d7

    :catchall_125
    move-exception v0

    move-object v15, v0

    :try_start_127
    invoke-virtual {v13, v15}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_d7

    .end local v14    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :cond_12b
    :goto_12b
    monitor-exit v12
    :try_end_12c
    .catchall {:try_start_127 .. :try_end_12c} :catchall_bd

    .line 294
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postPerformDrag()V

    .line 179
    return-object v13

    .line 182
    :cond_13b
    :try_start_13b
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    const/4 v14, 0x0

    invoke-virtual {v0, v13, v6, v14}, Lcom/android/server/wm/WindowManagerService;->windowForClientLocked(Lcom/android/server/wm/Session;Landroid/view/IWindow;Z)Lcom/android/server/wm/WindowState;

    move-result-object v0
    :try_end_142
    .catchall {:try_start_13b .. :try_end_142} :catchall_468

    move-object v15, v0

    .line 184
    .local v15, "callingWin":Lcom/android/server/wm/WindowState;
    if-eqz v15, :cond_3fe

    :try_start_145
    invoke-virtual {v15}, Lcom/android/server/wm/WindowState;->canReceiveTouchInput()Z

    move-result v0

    if-nez v0, :cond_158

    move/from16 v6, p6

    move v14, v2

    move v13, v5

    move/from16 v19, v9

    move-object/from16 v20, v11

    move-object/from16 v5, v18

    move v9, v1

    goto/16 :goto_409

    .line 201
    :cond_158
    invoke-virtual {v15}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v0
    :try_end_15c
    .catchall {:try_start_145 .. :try_end_15c} :catchall_3f1

    move-object v10, v0

    .line 202
    if-nez v10, :cond_1bc

    .line 203
    :try_start_15f
    const-string v0, "WindowManager"

    const-string v14, "display content is null"

    invoke-static {v0, v14}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_166
    .catchall {:try_start_15f .. :try_end_166} :catchall_1ac

    .line 204
    nop

    .line 239
    if-eqz v3, :cond_19c

    .line 240
    :try_start_169
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mTransactionFactory:Ljava/util/function/Supplier;

    .line 241
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl$Transaction;
    :try_end_173
    .catchall {:try_start_169 .. :try_end_173} :catchall_18c

    move-object v14, v0

    .line 242
    .restart local v14    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :try_start_174
    invoke-virtual {v14, v3}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 243
    invoke-virtual {v14}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_17a
    .catchall {:try_start_174 .. :try_end_17a} :catchall_17e

    .line 244
    :try_start_17a
    invoke-virtual {v14}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_17d
    .catchall {:try_start_17a .. :try_end_17d} :catchall_bd

    goto :goto_19c

    .line 240
    :catchall_17e
    move-exception v0

    move-object v13, v0

    if-eqz v14, :cond_19a

    :try_start_182
    invoke-virtual {v14}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_185
    .catchall {:try_start_182 .. :try_end_185} :catchall_186

    goto :goto_19a

    :catchall_186
    move-exception v0

    move-object v1, v0

    :try_start_188
    invoke-virtual {v13, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_19a

    .line 247
    .end local v14    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .end local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    :catchall_18c
    move-exception v0

    move v14, v2

    move-object v1, v3

    move-object v2, v6

    move/from16 v19, v9

    move-object/from16 v5, v18

    move/from16 v6, p6

    move/from16 v9, p10

    goto/16 :goto_4a2

    .line 240
    .restart local v14    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    :cond_19a
    :goto_19a
    nop

    .end local v9    # "callbackResult":Z
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .end local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local v18    # "dragToken":Landroid/os/IBinder;
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "callerPid":I
    .end local p2    # "callerUid":I
    .end local p3    # "window":Landroid/view/IWindow;
    .end local p4    # "flags":I
    .end local p5    # "surface":Landroid/view/SurfaceControl;
    .end local p6    # "touchSource":I
    .end local p7    # "touchDeviceId":I
    .end local p8    # "touchPointerId":I
    .end local p9    # "touchX":F
    .end local p10    # "touchY":F
    .end local p11    # "thumbCenterX":F
    .end local p12    # "thumbCenterY":F
    .end local p13    # "data":Landroid/content/ClipData;
    throw v13

    .end local v14    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v9    # "callbackResult":Z
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .restart local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v18    # "dragToken":Landroid/os/IBinder;
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "callerPid":I
    .restart local p2    # "callerUid":I
    .restart local p3    # "window":Landroid/view/IWindow;
    .restart local p4    # "flags":I
    .restart local p5    # "surface":Landroid/view/SurfaceControl;
    .restart local p6    # "touchSource":I
    .restart local p7    # "touchDeviceId":I
    .restart local p8    # "touchPointerId":I
    .restart local p9    # "touchX":F
    .restart local p10    # "touchY":F
    .restart local p11    # "thumbCenterX":F
    .restart local p12    # "thumbCenterY":F
    .restart local p13    # "data":Landroid/content/ClipData;
    :cond_19c
    :goto_19c
    monitor-exit v12
    :try_end_19d
    .catchall {:try_start_188 .. :try_end_19d} :catchall_18c

    .line 294
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postPerformDrag()V

    .line 204
    return-object v13

    .line 239
    .end local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    :catchall_1ac
    move-exception v0

    move v14, v2

    move-object v1, v3

    move-object v2, v6

    move/from16 v19, v9

    move-object/from16 v20, v11

    move-object/from16 v5, v18

    move/from16 v6, p6

    move/from16 v9, p10

    goto/16 :goto_477

    .line 207
    .restart local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    :cond_1bc
    and-int/lit16 v0, v5, 0x200

    if-nez v0, :cond_1c4

    .line 208
    const v0, 0x3f350481    # 0.7071f

    goto :goto_1c6

    :cond_1c4
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1c6
    move v1, v0

    .line 209
    .local v1, "alpha":F
    :try_start_1c7
    invoke-interface/range {p3 .. p3}, Landroid/view/IWindow;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    move v14, v7

    move-object v7, v0

    .line 210
    .local v7, "winBinder":Landroid/os/IBinder;
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    move-object v4, v0

    .line 211
    .local v4, "token":Landroid/os/IBinder;
    new-instance v0, Lcom/android/server/wm/DragState;

    iget-object v13, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;
    :try_end_1d7
    .catchall {:try_start_1c7 .. :try_end_1d7} :catchall_3de

    move/from16 v19, v9

    move-object/from16 v20, v11

    move/from16 v9, p10

    move v11, v1

    .end local v1    # "alpha":F
    .end local v9    # "callbackResult":Z
    .local v11, "alpha":F
    .local v19, "callbackResult":Z
    .local v20, "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    move-object v1, v0

    move v14, v2

    move-object v2, v13

    move-object v13, v3

    move-object/from16 v3, p0

    move v13, v5

    move-object/from16 v5, p5

    move/from16 v6, p4

    :try_start_1e9
    invoke-direct/range {v1 .. v7}, Lcom/android/server/wm/DragState;-><init>(Lcom/android/server/wm/WindowManagerService;Lcom/android/server/wm/DragDropController;Landroid/os/IBinder;Landroid/view/SurfaceControl;ILandroid/os/IBinder;)V

    iput-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;
    :try_end_1ee
    .catchall {:try_start_1e9 .. :try_end_1ee} :catchall_3d3

    .line 212
    const/4 v1, 0x0

    .line 213
    .end local p5    # "surface":Landroid/view/SurfaceControl;
    .local v1, "surface":Landroid/view/SurfaceControl;
    :try_start_1ef
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    move/from16 v2, p1

    iput v2, v0, Lcom/android/server/wm/DragState;->mPid:I

    .line 214
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    move/from16 v3, p2

    iput v3, v0, Lcom/android/server/wm/DragState;->mUid:I

    .line 215
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iput v11, v0, Lcom/android/server/wm/DragState;->mOriginalAlpha:F

    .line 216
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget v5, v15, Lcom/android/server/wm/WindowState;->mGlobalScale:F

    iput v5, v0, Lcom/android/server/wm/DragState;->mAnimatedScale:F

    .line 217
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;
    :try_end_207
    .catchall {:try_start_1ef .. :try_end_207} :catchall_3ca

    move-object/from16 v5, v18

    .end local v18    # "dragToken":Landroid/os/IBinder;
    .local v5, "dragToken":Landroid/os/IBinder;
    :try_start_209
    iput-object v5, v0, Lcom/android/server/wm/DragState;->mToken:Landroid/os/IBinder;

    .line 218
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iput-object v10, v0, Lcom/android/server/wm/DragState;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 219
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    move-object/from16 v6, p13

    iput-object v6, v0, Lcom/android/server/wm/DragState;->mData:Landroid/content/ClipData;
    :try_end_215
    .catchall {:try_start_209 .. :try_end_215} :catchall_3c6

    .line 221
    and-int/lit16 v0, v13, 0x400

    if-nez v0, :cond_366

    .line 222
    :try_start_219
    invoke-virtual {v10}, Lcom/android/server/wm/DisplayContent;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 223
    .local v0, "display":Landroid/view/Display;
    iget-object v2, v8, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    iget-object v3, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    move-object/from16 v18, v4

    .end local v4    # "token":Landroid/os/IBinder;
    .local v18, "token":Landroid/os/IBinder;
    iget-object v4, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v4, v4, Lcom/android/server/wm/WindowManagerService;->mInputManager:Lcom/android/server/input/InputManagerService;

    iget-object v6, v15, Lcom/android/server/wm/WindowState;->mInputChannel:Landroid/view/InputChannel;

    invoke-interface {v2, v3, v0, v4, v6}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->registerInputChannel(Lcom/android/server/wm/DragState;Landroid/view/Display;Lcom/android/server/input/InputManagerService;Landroid/view/InputChannel;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v2
    :try_end_233
    .catchall {:try_start_219 .. :try_end_233} :catchall_35b

    .line 226
    .end local v0    # "display":Landroid/view/Display;
    .end local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .local v2, "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    nop

    .line 239
    .end local v7    # "winBinder":Landroid/os/IBinder;
    .end local v11    # "alpha":F
    .end local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    .end local v18    # "token":Landroid/os/IBinder;
    if-eqz v1, :cond_262

    .line 240
    :try_start_236
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mTransactionFactory:Ljava/util/function/Supplier;

    .line 241
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl$Transaction;
    :try_end_240
    .catchall {:try_start_236 .. :try_end_240} :catchall_24b

    move-object v3, v0

    .line 242
    .local v3, "transaction":Landroid/view/SurfaceControl$Transaction;
    :try_start_241
    invoke-virtual {v3, v1}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 243
    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_247
    .catchall {:try_start_241 .. :try_end_247} :catchall_253

    .line 244
    :try_start_247
    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_24a
    .catchall {:try_start_247 .. :try_end_24a} :catchall_24b

    .line 240
    .end local v3    # "transaction":Landroid/view/SurfaceControl$Transaction;
    goto :goto_262

    .line 247
    :catchall_24b
    move-exception v0

    move/from16 v6, p6

    :goto_24e
    move-object v11, v2

    move-object/from16 v2, p3

    goto/16 :goto_4a2

    .line 240
    .restart local v3    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :catchall_253
    move-exception v0

    move-object v4, v0

    if-eqz v3, :cond_260

    :try_start_257
    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_25a
    .catchall {:try_start_257 .. :try_end_25a} :catchall_25b

    goto :goto_260

    :catchall_25b
    move-exception v0

    move-object v6, v0

    :try_start_25d
    invoke-virtual {v4, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_260
    :goto_260
    nop

    .end local v1    # "surface":Landroid/view/SurfaceControl;
    .end local v2    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .end local v19    # "callbackResult":Z
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "callerPid":I
    .end local p2    # "callerUid":I
    .end local p3    # "window":Landroid/view/IWindow;
    .end local p4    # "flags":I
    .end local p6    # "touchSource":I
    .end local p7    # "touchDeviceId":I
    .end local p8    # "touchPointerId":I
    .end local p9    # "touchX":F
    .end local p10    # "touchY":F
    .end local p11    # "thumbCenterX":F
    .end local p12    # "thumbCenterY":F
    .end local p13    # "data":Landroid/content/ClipData;
    throw v4
    :try_end_262
    .catchall {:try_start_25d .. :try_end_262} :catchall_24b

    .line 247
    .end local v3    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v1    # "surface":Landroid/view/SurfaceControl;
    .restart local v2    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .restart local v19    # "callbackResult":Z
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "callerPid":I
    .restart local p2    # "callerUid":I
    .restart local p3    # "window":Landroid/view/IWindow;
    .restart local p4    # "flags":I
    .restart local p6    # "touchSource":I
    .restart local p7    # "touchDeviceId":I
    .restart local p8    # "touchPointerId":I
    .restart local p9    # "touchX":F
    .restart local p10    # "touchY":F
    .restart local p11    # "thumbCenterX":F
    .restart local p12    # "thumbCenterY":F
    .restart local p13    # "data":Landroid/content/ClipData;
    :cond_262
    :goto_262
    :try_start_262
    monitor-exit v12
    :try_end_263
    .catchall {:try_start_262 .. :try_end_263} :catchall_352

    :try_start_263
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V
    :try_end_266
    .catchall {:try_start_263 .. :try_end_266} :catchall_34a

    .line 249
    const/4 v3, 0x0

    .line 251
    .local v3, "touchFocusTransferred":Z
    :try_start_267
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x1388

    invoke-virtual {v2, v6, v7, v0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_275
    .catch Ljava/lang/Exception; {:try_start_267 .. :try_end_275} :catch_27e
    .catchall {:try_start_267 .. :try_end_275} :catchall_277

    move v3, v0

    .line 256
    goto :goto_287

    .line 294
    .end local v2    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local v3    # "touchFocusTransferred":Z
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    :catchall_277
    move-exception v0

    move-object/from16 v2, p3

    move/from16 v6, p6

    goto/16 :goto_4b6

    .line 253
    .restart local v2    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v3    # "touchFocusTransferred":Z
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    :catch_27e
    move-exception v0

    nop

    .line 254
    .local v0, "exception":Ljava/lang/Exception;
    :try_start_280
    const-string v4, "WindowManager"

    const-string v6, "Exception thrown while waiting for touch focus transfer"

    invoke-static {v4, v6, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 258
    .end local v0    # "exception":Ljava/lang/Exception;
    :goto_287
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v4, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v4
    :try_end_28f
    .catchall {:try_start_280 .. :try_end_28f} :catchall_34a

    .line 259
    if-nez v3, :cond_2b7

    .line 260
    :try_start_291
    const-string v0, "WindowManager"

    const-string v6, "Unable to transfer touch focus"

    invoke-static {v0, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v0}, Lcom/android/server/wm/DragState;->closeLocked()V

    .line 262
    monitor-exit v4
    :try_end_29e
    .catchall {:try_start_291 .. :try_end_29e} :catchall_2ae

    .line 294
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postPerformDrag()V

    .line 262
    const/4 v4, 0x0

    return-object v4

    .line 291
    :catchall_2ae
    move-exception v0

    move/from16 v6, p6

    :goto_2b1
    move/from16 v11, p11

    :goto_2b3
    move/from16 v15, p12

    goto/16 :goto_345

    .line 265
    :cond_2b7
    :try_start_2b7
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget-object v0, v0, Lcom/android/server/wm/DragState;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 266
    .local v0, "surfaceControl":Landroid/view/SurfaceControl;
    iget-object v6, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v6, v14, v9}, Lcom/android/server/wm/DragState;->broadcastDragStartedLocked(FF)V
    :try_end_2c0
    .catchall {:try_start_2b7 .. :try_end_2c0} :catchall_2ae

    .line 267
    move/from16 v6, p6

    and-int/lit16 v7, v6, 0x2002

    const/16 v11, 0x2002

    if-ne v7, v11, :cond_2ee

    .line 268
    :try_start_2c8
    invoke-static {}, Landroid/hardware/input/InputManagerGlobal;->getInstance()Landroid/hardware/input/InputManagerGlobal;

    move-result-object v20

    iget-object v7, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v7, v7, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    .line 269
    const/16 v11, 0x3fd

    invoke-static {v7, v11}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object v21

    iget-object v7, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget-object v7, v7, Lcom/android/server/wm/DragState;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 271
    invoke-virtual {v7}, Lcom/android/server/wm/DisplayContent;->getDisplayId()I

    move-result v22

    iget-object v7, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    .line 272
    invoke-virtual {v7}, Lcom/android/server/wm/DragState;->getInputToken()Landroid/os/IBinder;

    move-result-object v25

    .line 268
    move/from16 v23, p7

    move/from16 v24, p8

    invoke-virtual/range {v20 .. v25}, Landroid/hardware/input/InputManagerGlobal;->setPointerIcon(Landroid/view/PointerIcon;IIILandroid/os/IBinder;)Z

    goto :goto_2ee

    .line 291
    .end local v0    # "surfaceControl":Landroid/view/SurfaceControl;
    :catchall_2ec
    move-exception v0

    goto :goto_2b1

    .line 275
    .restart local v0    # "surfaceControl":Landroid/view/SurfaceControl;
    :cond_2ee
    :goto_2ee
    iget-object v7, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;
    :try_end_2f0
    .catchall {:try_start_2c8 .. :try_end_2f0} :catchall_2ec

    move/from16 v11, p11

    :try_start_2f2
    iput v11, v7, Lcom/android/server/wm/DragState;->mThumbOffsetX:F

    .line 276
    iget-object v7, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;
    :try_end_2f6
    .catchall {:try_start_2f2 .. :try_end_2f6} :catchall_342

    move/from16 v15, p12

    :try_start_2f8
    iput v15, v7, Lcom/android/server/wm/DragState;->mThumbOffsetY:F

    .line 279
    sget-boolean v7, Lcom/android/server/wm/WindowManagerDebugConfig;->SHOW_LIGHT_TRANSACTIONS:Z

    if-eqz v7, :cond_308

    .line 280
    const-string v7, "WindowManager"

    const-string v12, ">>> OPEN TRANSACTION performDrag"

    invoke-static {v7, v12}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_308

    .line 291
    .end local v0    # "surfaceControl":Landroid/view/SurfaceControl;
    :catchall_306
    move-exception v0

    goto :goto_345

    .line 283
    .restart local v0    # "surfaceControl":Landroid/view/SurfaceControl;
    :cond_308
    :goto_308
    iget-object v7, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget-object v7, v7, Lcom/android/server/wm/DragState;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    .line 284
    .local v7, "transaction":Landroid/view/SurfaceControl$Transaction;
    iget-object v12, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget v12, v12, Lcom/android/server/wm/DragState;->mOriginalAlpha:F

    invoke-virtual {v7, v0, v12}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 285
    invoke-virtual {v7, v0}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 286
    invoke-virtual {v10, v7, v0}, Lcom/android/server/wm/DisplayContent;->reparentToOverlay(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;)V

    .line 287
    iget-object v12, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    move-object/from16 p5, v0

    .end local v0    # "surfaceControl":Landroid/view/SurfaceControl;
    .local p5, "surfaceControl":Landroid/view/SurfaceControl;
    const/4 v0, 0x1

    invoke-virtual {v12, v0, v14, v9}, Lcom/android/server/wm/DragState;->updateDragSurfaceLocked(ZFF)V

    .line 288
    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->SHOW_LIGHT_TRANSACTIONS:Z

    if-eqz v0, :cond_32c

    .line 289
    const-string v0, "WindowManager"

    const-string v12, "<<< CLOSE TRANSACTION performDrag"

    invoke-static {v0, v12}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    .end local v7    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .end local p5    # "surfaceControl":Landroid/view/SurfaceControl;
    :cond_32c
    monitor-exit v4
    :try_end_32d
    .catchall {:try_start_2f8 .. :try_end_32d} :catchall_306

    :try_start_32d
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V
    :try_end_330
    .catchall {:try_start_32d .. :try_end_330} :catchall_33d

    .line 292
    nop

    .line 294
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postPerformDrag()V

    .line 292
    return-object v5

    .line 294
    .end local v2    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local v3    # "touchFocusTransferred":Z
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    :catchall_33d
    move-exception v0

    :goto_33e
    move-object/from16 v2, p3

    goto/16 :goto_4b6

    .line 291
    .restart local v2    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v3    # "touchFocusTransferred":Z
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    :catchall_342
    move-exception v0

    goto/16 :goto_2b3

    :goto_345
    :try_start_345
    monitor-exit v4
    :try_end_346
    .catchall {:try_start_345 .. :try_end_346} :catchall_306

    :try_start_346
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v1    # "surface":Landroid/view/SurfaceControl;
    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v19    # "callbackResult":Z
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "callerPid":I
    .end local p2    # "callerUid":I
    .end local p3    # "window":Landroid/view/IWindow;
    .end local p4    # "flags":I
    .end local p6    # "touchSource":I
    .end local p7    # "touchDeviceId":I
    .end local p8    # "touchPointerId":I
    .end local p9    # "touchX":F
    .end local p10    # "touchY":F
    .end local p11    # "thumbCenterX":F
    .end local p12    # "thumbCenterY":F
    .end local p13    # "data":Landroid/content/ClipData;
    throw v0
    :try_end_34a
    .catchall {:try_start_346 .. :try_end_34a} :catchall_33d

    .line 294
    .end local v2    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local v3    # "touchFocusTransferred":Z
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .restart local v1    # "surface":Landroid/view/SurfaceControl;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v19    # "callbackResult":Z
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "callerPid":I
    .restart local p2    # "callerUid":I
    .restart local p3    # "window":Landroid/view/IWindow;
    .restart local p4    # "flags":I
    .restart local p6    # "touchSource":I
    .restart local p7    # "touchDeviceId":I
    .restart local p8    # "touchPointerId":I
    .restart local p9    # "touchX":F
    .restart local p10    # "touchY":F
    .restart local p11    # "thumbCenterX":F
    .restart local p12    # "thumbCenterY":F
    .restart local p13    # "data":Landroid/content/ClipData;
    :catchall_34a
    move-exception v0

    move/from16 v6, p6

    move/from16 v11, p11

    move/from16 v15, p12

    goto :goto_33e

    .line 247
    .restart local v2    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    :catchall_352
    move-exception v0

    move/from16 v6, p6

    move/from16 v11, p11

    move/from16 v15, p12

    goto/16 :goto_24e

    .line 239
    .end local v2    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    :catchall_35b
    move-exception v0

    move/from16 v6, p6

    move/from16 v11, p11

    move/from16 v15, p12

    :goto_362
    move-object/from16 v2, p3

    goto/16 :goto_477

    .line 228
    .restart local v4    # "token":Landroid/os/IBinder;
    .local v7, "winBinder":Landroid/os/IBinder;
    .restart local v11    # "alpha":F
    .restart local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    :cond_366
    move/from16 v6, p6

    move-object/from16 v18, v4

    .end local v4    # "token":Landroid/os/IBinder;
    .restart local v18    # "token":Landroid/os/IBinder;
    :try_start_36a
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v0, v14, v9}, Lcom/android/server/wm/DragState;->broadcastDragStartedLocked(FF)V

    .line 231
    iget-object v0, v15, Lcom/android/server/wm/WindowState;->mClient:Landroid/view/IWindow;

    invoke-interface {v0}, Landroid/view/IWindow;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 232
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/wm/DragDropController;->getAccessibilityManager()Landroid/view/accessibility/AccessibilityManager;

    move-result-object v2

    const v3, 0xea60

    const/4 v4, 0x4

    invoke-virtual {v2, v3, v4}, Landroid/view/accessibility/AccessibilityManager;->getRecommendedTimeoutMillis(II)I

    move-result v2

    int-to-long v2, v2

    .line 231
    const/4 v4, 0x0

    invoke-virtual {v8, v4, v0, v2, v3}, Lcom/android/server/wm/DragDropController;->sendTimeoutMessage(ILjava/lang/Object;J)V
    :try_end_386
    .catchall {:try_start_36a .. :try_end_386} :catchall_3c4

    .line 236
    nop

    .line 239
    if-eqz v1, :cond_3b4

    .line 240
    :try_start_389
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mTransactionFactory:Ljava/util/function/Supplier;

    .line 241
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl$Transaction;
    :try_end_393
    .catchall {:try_start_389 .. :try_end_393} :catchall_39e

    move-object v2, v0

    .line 242
    .local v2, "transaction":Landroid/view/SurfaceControl$Transaction;
    :try_start_394
    invoke-virtual {v2, v1}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 243
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_39a
    .catchall {:try_start_394 .. :try_end_39a} :catchall_3a5

    .line 244
    :try_start_39a
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_39d
    .catchall {:try_start_39a .. :try_end_39d} :catchall_39e

    goto :goto_3b4

    .line 247
    .end local v2    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .end local v7    # "winBinder":Landroid/os/IBinder;
    .end local v11    # "alpha":F
    .end local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    .end local v18    # "token":Landroid/os/IBinder;
    :catchall_39e
    move-exception v0

    move-object/from16 v2, p3

    move-object/from16 v11, v20

    goto/16 :goto_4a2

    .line 240
    .restart local v2    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v7    # "winBinder":Landroid/os/IBinder;
    .restart local v11    # "alpha":F
    .restart local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    .restart local v18    # "token":Landroid/os/IBinder;
    :catchall_3a5
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_3b2

    :try_start_3a9
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_3ac
    .catchall {:try_start_3a9 .. :try_end_3ac} :catchall_3ad

    goto :goto_3b2

    :catchall_3ad
    move-exception v0

    move-object v4, v0

    :try_start_3af
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3b2
    :goto_3b2
    nop

    .end local v1    # "surface":Landroid/view/SurfaceControl;
    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .end local v19    # "callbackResult":Z
    .end local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "callerPid":I
    .end local p2    # "callerUid":I
    .end local p3    # "window":Landroid/view/IWindow;
    .end local p4    # "flags":I
    .end local p6    # "touchSource":I
    .end local p7    # "touchDeviceId":I
    .end local p8    # "touchPointerId":I
    .end local p9    # "touchX":F
    .end local p10    # "touchY":F
    .end local p11    # "thumbCenterX":F
    .end local p12    # "thumbCenterY":F
    .end local p13    # "data":Landroid/content/ClipData;
    throw v3

    .end local v2    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v1    # "surface":Landroid/view/SurfaceControl;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .restart local v19    # "callbackResult":Z
    .restart local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "callerPid":I
    .restart local p2    # "callerUid":I
    .restart local p3    # "window":Landroid/view/IWindow;
    .restart local p4    # "flags":I
    .restart local p6    # "touchSource":I
    .restart local p7    # "touchDeviceId":I
    .restart local p8    # "touchPointerId":I
    .restart local p9    # "touchX":F
    .restart local p10    # "touchY":F
    .restart local p11    # "thumbCenterX":F
    .restart local p12    # "thumbCenterY":F
    .restart local p13    # "data":Landroid/content/ClipData;
    :cond_3b4
    :goto_3b4
    monitor-exit v12
    :try_end_3b5
    .catchall {:try_start_3af .. :try_end_3b5} :catchall_39e

    .line 294
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postPerformDrag()V

    .line 236
    return-object v5

    .line 239
    .end local v7    # "winBinder":Landroid/os/IBinder;
    .end local v11    # "alpha":F
    .end local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    .end local v18    # "token":Landroid/os/IBinder;
    :catchall_3c4
    move-exception v0

    goto :goto_362

    :catchall_3c6
    move-exception v0

    move/from16 v6, p6

    goto :goto_362

    .end local v5    # "dragToken":Landroid/os/IBinder;
    .local v18, "dragToken":Landroid/os/IBinder;
    :catchall_3ca
    move-exception v0

    move/from16 v6, p6

    move-object/from16 v5, v18

    move-object/from16 v2, p3

    .end local v18    # "dragToken":Landroid/os/IBinder;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    goto/16 :goto_477

    .end local v1    # "surface":Landroid/view/SurfaceControl;
    .end local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v18    # "dragToken":Landroid/os/IBinder;
    .local p5, "surface":Landroid/view/SurfaceControl;
    :catchall_3d3
    move-exception v0

    move/from16 v6, p6

    move-object/from16 v5, v18

    move-object/from16 v2, p3

    move-object/from16 v1, p5

    .end local v18    # "dragToken":Landroid/os/IBinder;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    goto/16 :goto_477

    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v19    # "callbackResult":Z
    .end local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v9    # "callbackResult":Z
    .local v11, "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v18    # "dragToken":Landroid/os/IBinder;
    :catchall_3de
    move-exception v0

    move/from16 v6, p6

    move v14, v2

    move v13, v5

    move/from16 v19, v9

    move-object/from16 v20, v11

    move-object/from16 v5, v18

    move/from16 v9, p10

    :goto_3eb
    move-object/from16 v2, p3

    move-object/from16 v1, p5

    .end local v9    # "callbackResult":Z
    .end local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local v18    # "dragToken":Landroid/os/IBinder;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v19    # "callbackResult":Z
    .restart local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    :goto_3ef
    goto/16 :goto_477

    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v19    # "callbackResult":Z
    .end local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v9    # "callbackResult":Z
    .restart local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v18    # "dragToken":Landroid/os/IBinder;
    :catchall_3f1
    move-exception v0

    move/from16 v6, p6

    move v14, v2

    move v13, v5

    move/from16 v19, v9

    move-object/from16 v20, v11

    move-object/from16 v5, v18

    move v9, v1

    goto :goto_3eb

    .line 184
    .restart local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    :cond_3fe
    move/from16 v6, p6

    move v14, v2

    move v13, v5

    move/from16 v19, v9

    move-object/from16 v20, v11

    move-object/from16 v5, v18

    move v9, v1

    .line 185
    .end local v9    # "callbackResult":Z
    .end local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local v18    # "dragToken":Landroid/os/IBinder;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v19    # "callbackResult":Z
    .restart local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    :goto_409
    :try_start_409
    const-string v0, "WindowManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad requesting window "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_415
    .catchall {:try_start_409 .. :try_end_415} :catchall_464

    move-object/from16 v2, p3

    :try_start_417
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_421
    .catchall {:try_start_417 .. :try_end_421} :catchall_460

    .line 186
    nop

    .line 239
    move-object/from16 v1, p5

    if-eqz v1, :cond_44f

    .line 240
    :try_start_426
    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mTransactionFactory:Ljava/util/function/Supplier;

    .line 241
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl$Transaction;
    :try_end_430
    .catchall {:try_start_426 .. :try_end_430} :catchall_43b

    move-object v3, v0

    .line 242
    .local v3, "transaction":Landroid/view/SurfaceControl$Transaction;
    :try_start_431
    invoke-virtual {v3, v1}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 243
    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_437
    .catchall {:try_start_431 .. :try_end_437} :catchall_440

    .line 244
    :try_start_437
    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_43a
    .catchall {:try_start_437 .. :try_end_43a} :catchall_43b

    goto :goto_44f

    .line 247
    .end local v3    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .end local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    :catchall_43b
    move-exception v0

    move-object/from16 v11, v20

    goto/16 :goto_4a2

    .line 240
    .restart local v3    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    :catchall_440
    move-exception v0

    move-object v4, v0

    if-eqz v3, :cond_44d

    :try_start_444
    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_447
    .catchall {:try_start_444 .. :try_end_447} :catchall_448

    goto :goto_44d

    :catchall_448
    move-exception v0

    move-object v7, v0

    :try_start_44a
    invoke-virtual {v4, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_44d
    :goto_44d
    nop

    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .end local v19    # "callbackResult":Z
    .end local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "callerPid":I
    .end local p2    # "callerUid":I
    .end local p3    # "window":Landroid/view/IWindow;
    .end local p4    # "flags":I
    .end local p5    # "surface":Landroid/view/SurfaceControl;
    .end local p6    # "touchSource":I
    .end local p7    # "touchDeviceId":I
    .end local p8    # "touchPointerId":I
    .end local p9    # "touchX":F
    .end local p10    # "touchY":F
    .end local p11    # "thumbCenterX":F
    .end local p12    # "thumbCenterY":F
    .end local p13    # "data":Landroid/content/ClipData;
    throw v4

    .end local v3    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .restart local v19    # "callbackResult":Z
    .restart local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "callerPid":I
    .restart local p2    # "callerUid":I
    .restart local p3    # "window":Landroid/view/IWindow;
    .restart local p4    # "flags":I
    .restart local p5    # "surface":Landroid/view/SurfaceControl;
    .restart local p6    # "touchSource":I
    .restart local p7    # "touchDeviceId":I
    .restart local p8    # "touchPointerId":I
    .restart local p9    # "touchX":F
    .restart local p10    # "touchY":F
    .restart local p11    # "thumbCenterX":F
    .restart local p12    # "thumbCenterY":F
    .restart local p13    # "data":Landroid/content/ClipData;
    :cond_44f
    :goto_44f
    monitor-exit v12
    :try_end_450
    .catchall {:try_start_44a .. :try_end_450} :catchall_43b

    .line 294
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    iget-object v0, v8, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v0}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postPerformDrag()V

    .line 186
    const/4 v3, 0x0

    return-object v3

    .line 239
    .end local v15    # "callingWin":Lcom/android/server/wm/WindowState;
    :catchall_460
    move-exception v0

    :goto_461
    move-object/from16 v1, p5

    goto :goto_477

    :catchall_464
    move-exception v0

    move-object/from16 v2, p3

    goto :goto_461

    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v19    # "callbackResult":Z
    .end local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v9    # "callbackResult":Z
    .restart local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v18    # "dragToken":Landroid/os/IBinder;
    :catchall_468
    move-exception v0

    move v14, v2

    move-object v2, v6

    move/from16 v19, v9

    move-object/from16 v20, v11

    move-object/from16 v5, v18

    move/from16 v6, p6

    move v9, v1

    move-object v1, v3

    goto/16 :goto_3ef

    .end local v9    # "callbackResult":Z
    .end local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local v18    # "dragToken":Landroid/os/IBinder;
    .end local p5    # "surface":Landroid/view/SurfaceControl;
    .restart local v1    # "surface":Landroid/view/SurfaceControl;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v19    # "callbackResult":Z
    .restart local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    :goto_477
    if-eqz v1, :cond_4a0

    .line 240
    :try_start_479
    iget-object v3, v8, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mTransactionFactory:Ljava/util/function/Supplier;

    .line 241
    invoke-interface {v3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/SurfaceControl$Transaction;
    :try_end_483
    .catchall {:try_start_479 .. :try_end_483} :catchall_48d

    .line 242
    .restart local v3    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :try_start_483
    invoke-virtual {v3, v1}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 243
    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_489
    .catchall {:try_start_483 .. :try_end_489} :catchall_491

    .line 244
    :try_start_489
    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_48c
    .catchall {:try_start_489 .. :try_end_48c} :catchall_48d

    goto :goto_4a0

    .line 247
    .end local v3    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :catchall_48d
    move-exception v0

    move-object/from16 v11, v20

    goto :goto_4a2

    .line 240
    .restart local v3    # "transaction":Landroid/view/SurfaceControl$Transaction;
    :catchall_491
    move-exception v0

    move-object v4, v0

    if-eqz v3, :cond_49e

    :try_start_495
    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_498
    .catchall {:try_start_495 .. :try_end_498} :catchall_499

    goto :goto_49e

    :catchall_499
    move-exception v0

    move-object v7, v0

    :try_start_49b
    invoke-virtual {v4, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_49e
    :goto_49e
    nop

    .end local v1    # "surface":Landroid/view/SurfaceControl;
    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .end local v19    # "callbackResult":Z
    .end local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "callerPid":I
    .end local p2    # "callerUid":I
    .end local p3    # "window":Landroid/view/IWindow;
    .end local p4    # "flags":I
    .end local p6    # "touchSource":I
    .end local p7    # "touchDeviceId":I
    .end local p8    # "touchPointerId":I
    .end local p9    # "touchX":F
    .end local p10    # "touchY":F
    .end local p11    # "thumbCenterX":F
    .end local p12    # "thumbCenterY":F
    .end local p13    # "data":Landroid/content/ClipData;
    throw v4

    .line 246
    .end local v3    # "transaction":Landroid/view/SurfaceControl$Transaction;
    .restart local v1    # "surface":Landroid/view/SurfaceControl;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .restart local v19    # "callbackResult":Z
    .restart local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "callerPid":I
    .restart local p2    # "callerUid":I
    .restart local p3    # "window":Landroid/view/IWindow;
    .restart local p4    # "flags":I
    .restart local p6    # "touchSource":I
    .restart local p7    # "touchDeviceId":I
    .restart local p8    # "touchPointerId":I
    .restart local p9    # "touchX":F
    .restart local p10    # "touchY":F
    .restart local p11    # "thumbCenterX":F
    .restart local p12    # "thumbCenterY":F
    .restart local p13    # "data":Landroid/content/ClipData;
    :cond_4a0
    :goto_4a0
    nop

    .end local v1    # "surface":Landroid/view/SurfaceControl;
    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .end local v19    # "callbackResult":Z
    .end local v20    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "callerPid":I
    .end local p2    # "callerUid":I
    .end local p3    # "window":Landroid/view/IWindow;
    .end local p4    # "flags":I
    .end local p6    # "touchSource":I
    .end local p7    # "touchDeviceId":I
    .end local p8    # "touchPointerId":I
    .end local p9    # "touchX":F
    .end local p10    # "touchY":F
    .end local p11    # "thumbCenterX":F
    .end local p12    # "thumbCenterY":F
    .end local p13    # "data":Landroid/content/ClipData;
    throw v0
    :try_end_4a2
    .catchall {:try_start_49b .. :try_end_4a2} :catchall_48d

    .line 247
    .restart local v1    # "surface":Landroid/view/SurfaceControl;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .restart local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v19    # "callbackResult":Z
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "callerPid":I
    .restart local p2    # "callerUid":I
    .restart local p3    # "window":Landroid/view/IWindow;
    .restart local p4    # "flags":I
    .restart local p6    # "touchSource":I
    .restart local p7    # "touchDeviceId":I
    .restart local p8    # "touchPointerId":I
    .restart local p9    # "touchX":F
    .restart local p10    # "touchY":F
    .restart local p11    # "thumbCenterX":F
    .restart local p12    # "thumbCenterY":F
    .restart local p13    # "data":Landroid/content/ClipData;
    :goto_4a2
    :try_start_4a2
    monitor-exit v12
    :try_end_4a3
    .catchall {:try_start_4a2 .. :try_end_4a3} :catchall_4a9

    :try_start_4a3
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v1    # "surface":Landroid/view/SurfaceControl;
    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v19    # "callbackResult":Z
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "callerPid":I
    .end local p2    # "callerUid":I
    .end local p3    # "window":Landroid/view/IWindow;
    .end local p4    # "flags":I
    .end local p6    # "touchSource":I
    .end local p7    # "touchDeviceId":I
    .end local p8    # "touchPointerId":I
    .end local p9    # "touchX":F
    .end local p10    # "touchY":F
    .end local p11    # "thumbCenterX":F
    .end local p12    # "thumbCenterY":F
    .end local p13    # "data":Landroid/content/ClipData;
    throw v0
    :try_end_4a7
    .catchall {:try_start_4a3 .. :try_end_4a7} :catchall_4a7

    .line 294
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .end local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .restart local v1    # "surface":Landroid/view/SurfaceControl;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v19    # "callbackResult":Z
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "callerPid":I
    .restart local p2    # "callerUid":I
    .restart local p3    # "window":Landroid/view/IWindow;
    .restart local p4    # "flags":I
    .restart local p6    # "touchSource":I
    .restart local p7    # "touchDeviceId":I
    .restart local p8    # "touchPointerId":I
    .restart local p9    # "touchX":F
    .restart local p10    # "touchY":F
    .restart local p11    # "thumbCenterX":F
    .restart local p12    # "thumbCenterY":F
    .restart local p13    # "data":Landroid/content/ClipData;
    :catchall_4a7
    move-exception v0

    goto :goto_4b6

    .line 247
    .restart local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .restart local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    :catchall_4a9
    move-exception v0

    goto :goto_4a2

    .line 294
    .end local v1    # "surface":Landroid/view/SurfaceControl;
    .end local v5    # "dragToken":Landroid/os/IBinder;
    .end local v10    # "displayContent":Lcom/android/server/wm/DisplayContent;
    .end local v11    # "touchFocusTransferredFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Boolean;>;"
    .end local v19    # "callbackResult":Z
    .restart local v9    # "callbackResult":Z
    .restart local v18    # "dragToken":Landroid/os/IBinder;
    .restart local p5    # "surface":Landroid/view/SurfaceControl;
    :catchall_4ab
    move-exception v0

    move v14, v2

    move-object v2, v6

    move/from16 v19, v9

    move-object/from16 v5, v18

    move/from16 v6, p6

    move v9, v1

    move-object v1, v3

    .end local v9    # "callbackResult":Z
    .end local v18    # "dragToken":Landroid/os/IBinder;
    .end local p5    # "surface":Landroid/view/SurfaceControl;
    .restart local v1    # "surface":Landroid/view/SurfaceControl;
    .restart local v5    # "dragToken":Landroid/os/IBinder;
    .restart local v19    # "callbackResult":Z
    :goto_4b6
    iget-object v3, v8, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v3}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postPerformDrag()V

    .line 295
    throw v0
.end method

.method registerCallback(Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;)V
    .registers 3
    .param p1, "callback"    # Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    .line 128
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 130
    return-void
.end method

.method reportDropResult(Landroid/view/IWindow;Z)V
    .registers 12
    .param p1, "window"    # Landroid/view/IWindow;
    .param p2, "consumed"    # Z

    .line 303
    invoke-interface {p1}, Landroid/view/IWindow;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 304
    .local v0, "token":Landroid/os/IBinder;
    sget-boolean v1, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_DRAG:Z

    if-eqz v1, :cond_26

    .line 305
    const-string v1, "WindowManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Drop result="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " reported by "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    :cond_26
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v1, p1, p2}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->preReportDropResult(Landroid/view/IWindow;Z)V

    .line 310
    :try_start_31
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v1, v1, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v1
    :try_end_39
    .catchall {:try_start_31 .. :try_end_39} :catchall_10c

    .line 311
    :try_start_39
    iget-object v2, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    if-nez v2, :cond_57

    .line 314
    const-string v2, "WindowManager"

    const-string v3, "Drop result given but no drag in progress"

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    monitor-exit v1
    :try_end_45
    .catchall {:try_start_39 .. :try_end_45} :catchall_54

    .line 362
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v1}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postReportDropResult()V

    .line 315
    return-void

    .line 360
    :catchall_54
    move-exception v2

    goto/16 :goto_12c

    .line 318
    :cond_57
    :try_start_57
    iget-object v2, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget-object v2, v2, Lcom/android/server/wm/DragState;->mToken:Landroid/os/IBinder;

    if-ne v2, v0, :cond_10e

    .line 327
    iget-object v2, p0, Lcom/android/server/wm/DragDropController;->mHandler:Landroid/os/Handler;

    invoke-interface {p1}, Landroid/view/IWindow;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 329
    iget-object v2, p0, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p1, v4}, Lcom/android/server/wm/WindowManagerService;->windowForClientLocked(Lcom/android/server/wm/Session;Landroid/view/IWindow;Z)Lcom/android/server/wm/WindowState;

    move-result-object v2

    .line 330
    .local v2, "callingWin":Lcom/android/server/wm/WindowState;
    if-nez v2, :cond_96

    .line 331
    const-string v3, "WindowManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bad result-reporting window "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    monitor-exit v1
    :try_end_87
    .catchall {:try_start_57 .. :try_end_87} :catchall_54

    .line 362
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v1}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postReportDropResult()V

    .line 332
    return-void

    .line 337
    :cond_96
    if-nez p2, :cond_b4

    :try_start_98
    iget-object v3, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget-object v3, v3, Lcom/android/server/wm/DragState;->mUnhandledDropEvent:Landroid/view/DragEvent;

    const-string v5, "window-drop"

    invoke-virtual {p0, v3, v5}, Lcom/android/server/wm/DragDropController;->notifyUnhandledDrop(Landroid/view/DragEvent;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b4

    .line 341
    monitor-exit v1
    :try_end_a5
    .catchall {:try_start_98 .. :try_end_a5} :catchall_54

    .line 362
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v1}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postReportDropResult()V

    .line 341
    return-void

    .line 344
    :cond_b4
    const/4 v3, 0x1

    if-eqz p2, :cond_c1

    :try_start_b7
    iget-object v5, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    .line 345
    invoke-virtual {v5, v2}, Lcom/android/server/wm/DragState;->targetInterceptsGlobalDrag(Lcom/android/server/wm/WindowState;)Z

    move-result v5

    if-eqz v5, :cond_c1

    move v5, v3

    goto :goto_c2

    :cond_c1
    move v5, v4

    :goto_c2
    nop

    .line 346
    .local v5, "relinquishDragSurfaceToDropTarget":Z
    iget-object v6, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    iget-object v6, v6, Lcom/android/server/wm/DragState;->mLocalWin:Landroid/os/IBinder;

    invoke-interface {v6, v0}, Landroid/os/IBinder;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ce

    move v4, v3

    :cond_ce
    move v3, v4

    .line 347
    .local v3, "isCrossWindowDrag":Z
    iget-object v4, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v4, p2, v5}, Lcom/android/server/wm/DragState;->endDragLocked(ZZ)V

    .line 349
    invoke-virtual {v2}, Lcom/android/server/wm/WindowState;->getTask()Lcom/android/server/wm/Task;

    move-result-object v4

    .line 350
    .local v4, "droppedWindowTask":Lcom/android/server/wm/Task;
    invoke-static {}, Lcom/android/window/flags/Flags;->delegateUnhandledDrags()Z

    move-result v6

    if-eqz v6, :cond_fb

    iget-object v6, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;
    :try_end_e0
    .catchall {:try_start_b7 .. :try_end_e0} :catchall_54

    if-eqz v6, :cond_fb

    if-eqz v4, :cond_fb

    if-eqz p2, :cond_fb

    if-eqz v3, :cond_fb

    .line 354
    :try_start_e8
    iget-object v6, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;

    invoke-virtual {v4}, Lcom/android/server/wm/Task;->getTaskInfo()Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v7

    invoke-interface {v6, v7}, Landroid/window/IGlobalDragListener;->onCrossWindowDrop(Landroid/app/ActivityManager$RunningTaskInfo;)V
    :try_end_f1
    .catch Landroid/os/RemoteException; {:try_start_e8 .. :try_end_f1} :catch_f2
    .catchall {:try_start_e8 .. :try_end_f1} :catchall_54

    .line 358
    goto :goto_fb

    .line 355
    :catch_f2
    move-exception v6

    nop

    .line 356
    .local v6, "e":Landroid/os/RemoteException;
    :try_start_f4
    const-string v7, "WindowManager"

    const-string v8, "Failed to call global drag listener for cross-window drop"

    invoke-static {v7, v8, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 360
    .end local v2    # "callingWin":Lcom/android/server/wm/WindowState;
    .end local v3    # "isCrossWindowDrag":Z
    .end local v4    # "droppedWindowTask":Lcom/android/server/wm/Task;
    .end local v5    # "relinquishDragSurfaceToDropTarget":Z
    .end local v6    # "e":Landroid/os/RemoteException;
    :cond_fb
    :goto_fb
    monitor-exit v1
    :try_end_fc
    .catchall {:try_start_f4 .. :try_end_fc} :catchall_54

    :try_start_fc
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V
    :try_end_ff
    .catchall {:try_start_fc .. :try_end_ff} :catchall_10c

    .line 362
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v1}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postReportDropResult()V

    .line 363
    nop

    .line 364
    return-void

    .line 362
    :catchall_10c
    move-exception v1

    goto :goto_131

    .line 320
    :cond_10e
    :try_start_10e
    const-string v2, "WindowManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid drop-result claim by "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "reportDropResult() by non-recipient"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "token":Landroid/os/IBinder;
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "window":Landroid/view/IWindow;
    .end local p2    # "consumed":Z
    throw v2

    .line 360
    .restart local v0    # "token":Landroid/os/IBinder;
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "window":Landroid/view/IWindow;
    .restart local p2    # "consumed":Z
    :goto_12c
    monitor-exit v1
    :try_end_12d
    .catchall {:try_start_10e .. :try_end_12d} :catchall_54

    :try_start_12d
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v0    # "token":Landroid/os/IBinder;
    .end local p0    # "this":Lcom/android/server/wm/DragDropController;
    .end local p1    # "window":Landroid/view/IWindow;
    .end local p2    # "consumed":Z
    throw v2
    :try_end_131
    .catchall {:try_start_12d .. :try_end_131} :catchall_10c

    .line 362
    .restart local v0    # "token":Landroid/os/IBinder;
    .restart local p0    # "this":Lcom/android/server/wm/DragDropController;
    .restart local p1    # "window":Landroid/view/IWindow;
    .restart local p2    # "consumed":Z
    :goto_131
    iget-object v2, p0, Lcom/android/server/wm/DragDropController;->mCallback:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;

    invoke-interface {v2}, Lcom/android/server/wm/WindowManagerInternal$IDragDropCallback;->postReportDropResult()V

    .line 363
    throw v1
.end method

.method reportDropWindow(Landroid/os/IBinder;FF)V
    .registers 6
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "x"    # F
    .param p3, "y"    # F

    .line 522
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    if-nez v0, :cond_c

    .line 523
    const-string v0, "WindowManager"

    const-string v1, "Drag state is closed."

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    return-void

    .line 527
    :cond_c
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 528
    :try_start_14
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v1, p1, p2, p3}, Lcom/android/server/wm/DragState;->reportDropWindowLock(Landroid/os/IBinder;FF)Z

    .line 529
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_1e

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .line 530
    return-void

    .line 529
    :catchall_1e
    move-exception v1

    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method sendDragStartedIfNeededLocked(Lcom/android/server/wm/WindowState;)V
    .registers 3
    .param p1, "window"    # Lcom/android/server/wm/WindowState;

    .line 152
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mDragState:Lcom/android/server/wm/DragState;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/DragState;->sendDragStartedIfNeededLocked(Lcom/android/server/wm/WindowState;)V

    .line 153
    return-void
.end method

.method sendHandlerMessage(ILjava/lang/Object;)V
    .registers 4
    .param p1, "what"    # I
    .param p2, "arg"    # Ljava/lang/Object;

    .line 498
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 499
    return-void
.end method

.method sendTimeoutMessage(ILjava/lang/Object;J)V
    .registers 7
    .param p1, "what"    # I
    .param p2, "arg"    # Ljava/lang/Object;
    .param p3, "timeoutMs"    # J

    .line 505
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 506
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 507
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/wm/DragDropController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0, p3, p4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 508
    return-void
.end method

.method public setGlobalDragListener(Landroid/window/IGlobalDragListener;)V
    .registers 5
    .param p1, "listener"    # Landroid/window/IGlobalDragListener;

    .line 136
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;

    invoke-interface {v0}, Landroid/window/IGlobalDragListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 137
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;

    invoke-interface {v0}, Landroid/window/IGlobalDragListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListenerDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 140
    :cond_18
    iput-object p1, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;

    .line 141
    if-eqz p1, :cond_32

    invoke-interface {p1}, Landroid/window/IGlobalDragListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 143
    :try_start_22
    iget-object v0, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;

    invoke-interface {v0}, Landroid/window/IGlobalDragListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListenerDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_2d} :catch_2e

    .line 147
    goto :goto_32

    .line 145
    :catch_2e
    move-exception v0

    .line 146
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/server/wm/DragDropController;->mGlobalDragListener:Landroid/window/IGlobalDragListener;

    .line 149
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_32
    :goto_32
    return-void
.end method
