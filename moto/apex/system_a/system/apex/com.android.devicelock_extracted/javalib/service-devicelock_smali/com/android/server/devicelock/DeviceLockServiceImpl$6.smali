.class Lcom/android/server/devicelock/DeviceLockServiceImpl$6;
.super Ljava/lang/Object;
.source "DeviceLockServiceImpl.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/devicelock/DeviceLockServiceImpl;->isDeviceLocked(Landroid/devicelock/IIsDeviceLockedCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Ljava/lang/Boolean;",
        "Ljava/lang/Exception;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

.field final synthetic val$callback:Landroid/devicelock/IIsDeviceLockedCallback;


# direct methods
.method constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/devicelock/IIsDeviceLockedCallback;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/devicelock/DeviceLockServiceImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 539
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$6;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$6;->val$callback:Landroid/devicelock/IIsDeviceLockedCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/Exception;)V
    .registers 5
    .param p1, "ex"    # Ljava/lang/Exception;

    .line 552
    const-string v0, "isDeviceLocked exception: "

    const-string v1, "DeviceLockServiceImpl"

    invoke-static {v1, v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 554
    :try_start_7
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$6;->val$callback:Landroid/devicelock/IIsDeviceLockedCallback;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$6;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    invoke-static {v2, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->-$$Nest$mgetParcelableException(Lcom/android/server/devicelock/DeviceLockServiceImpl;Ljava/lang/Exception;)Landroid/devicelock/ParcelableException;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/devicelock/IIsDeviceLockedCallback;->onError(Landroid/devicelock/ParcelableException;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_12} :catch_13

    .line 557
    goto :goto_19

    .line 555
    :catch_13
    move-exception v0

    .line 556
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "isDeviceLocked() - Unable to send error to the callback"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 558
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_19
    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 539
    check-cast p1, Ljava/lang/Exception;

    invoke-virtual {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$6;->onError(Ljava/lang/Exception;)V

    return-void
.end method

.method public onResult(Ljava/lang/Boolean;)V
    .registers 5
    .param p1, "isLocked"    # Ljava/lang/Boolean;

    .line 542
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "Device is locked"

    goto :goto_b

    :cond_9
    const-string v0, "Device is not locked"

    :goto_b
    const-string v1, "DeviceLockServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 544
    :try_start_10
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$6;->val$callback:Landroid/devicelock/IIsDeviceLockedCallback;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-interface {v0, v2}, Landroid/devicelock/IIsDeviceLockedCallback;->onIsDeviceLocked(Z)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_19} :catch_1a

    .line 547
    goto :goto_20

    .line 545
    :catch_1a
    move-exception v0

    .line 546
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "isDeviceLocked() - Unable to send result to the callback"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 548
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_20
    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 539
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$6;->onResult(Ljava/lang/Boolean;)V

    return-void
.end method
