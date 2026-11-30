.class Lcom/android/server/devicelock/DeviceLockServiceImpl$5;
.super Ljava/lang/Object;
.source "DeviceLockServiceImpl.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/devicelock/DeviceLockServiceImpl;->getLockUnlockOutcomeReceiver(Landroid/devicelock/ILockUnlockDeviceCallback;Ljava/lang/String;)Landroid/os/OutcomeReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Ljava/lang/Void;",
        "Ljava/lang/Exception;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

.field final synthetic val$callback:Landroid/devicelock/ILockUnlockDeviceCallback;

.field final synthetic val$successMessage:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Ljava/lang/String;Landroid/devicelock/ILockUnlockDeviceCallback;)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/devicelock/DeviceLockServiceImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 478
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;->val$successMessage:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;->val$callback:Landroid/devicelock/ILockUnlockDeviceCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/Exception;)V
    .registers 4
    .param p1, "ex"    # Ljava/lang/Exception;

    .line 487
    const-string v0, "DeviceLockServiceImpl"

    const-string v1, "Exception: "

    invoke-static {v0, v1, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 488
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;->val$callback:Landroid/devicelock/ILockUnlockDeviceCallback;

    invoke-static {v0, v1, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->-$$Nest$mreportDeviceLockedUnlocked(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/devicelock/ILockUnlockDeviceCallback;Ljava/lang/Exception;)V

    .line 489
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

    .line 478
    check-cast p1, Ljava/lang/Exception;

    invoke-virtual {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;->onError(Ljava/lang/Exception;)V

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

    .line 478
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;->onResult(Ljava/lang/Void;)V

    return-void
.end method

.method public onResult(Ljava/lang/Void;)V
    .registers 5
    .param p1, "ignored"    # Ljava/lang/Void;

    .line 481
    const-string v0, "DeviceLockServiceImpl"

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;->val$successMessage:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;->val$callback:Landroid/devicelock/ILockUnlockDeviceCallback;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->-$$Nest$mreportDeviceLockedUnlocked(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/devicelock/ILockUnlockDeviceCallback;Ljava/lang/Exception;)V

    .line 483
    return-void
.end method
