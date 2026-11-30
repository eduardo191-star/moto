.class interface abstract Lcom/android/server/input/InputManagerService$KeyboardBacklightControllerInterface;
.super Ljava/lang/Object;
.source "InputManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/input/InputManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "KeyboardBacklightControllerInterface"
.end annotation


# virtual methods
.method public decrementKeyboardBacklight(I)V
    .registers 2
    .param p1, "deviceId"    # I

    .line 3385
    return-void
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 2
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 3391
    return-void
.end method

.method public incrementKeyboardBacklight(I)V
    .registers 2
    .param p1, "deviceId"    # I

    .line 3384
    return-void
.end method

.method public notifyUserActivity()V
    .registers 1

    .line 3389
    return-void
.end method

.method public onInteractiveChanged(Z)V
    .registers 2
    .param p1, "isInteractive"    # Z

    .line 3388
    return-void
.end method

.method public registerKeyboardBacklightListener(Landroid/hardware/input/IKeyboardBacklightListener;I)V
    .registers 3
    .param p1, "l"    # Landroid/hardware/input/IKeyboardBacklightListener;
    .param p2, "pid"    # I

    .line 3386
    return-void
.end method

.method public systemRunning()V
    .registers 1

    .line 3390
    return-void
.end method

.method public unregisterKeyboardBacklightListener(Landroid/hardware/input/IKeyboardBacklightListener;I)V
    .registers 3
    .param p1, "l"    # Landroid/hardware/input/IKeyboardBacklightListener;
    .param p2, "pid"    # I

    .line 3387
    return-void
.end method
