.class Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;
.super Ljava/lang/Object;
.source "DeviceLockServiceImpl.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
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
.field final synthetic this$1:Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;

.field final synthetic val$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;Landroid/content/BroadcastReceiver$PendingResult;)V
    .registers 3
    .param p1, "this$1"    # Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;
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

    .line 158
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;->this$1:Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;

    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;->val$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private setResult(I)V
    .registers 3
    .param p1, "resultCode"    # I

    .line 161
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;->val$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0, p1}, Landroid/content/BroadcastReceiver$PendingResult;->setResultCode(I)V

    .line 163
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;->val$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 164
    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/Exception;)V
    .registers 4
    .param p1, "ex"    # Ljava/lang/Exception;

    .line 175
    const-string v0, "DeviceLockServiceImpl"

    const-string v1, "Exception clearing device: "

    invoke-static {v0, v1, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 177
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;->setResult(I)V

    .line 178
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

    .line 158
    check-cast p1, Ljava/lang/Exception;

    invoke-virtual {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;->onError(Ljava/lang/Exception;)V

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

    .line 158
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;->onResult(Ljava/lang/Void;)V

    return-void
.end method

.method public onResult(Ljava/lang/Void;)V
    .registers 4
    .param p1, "ignored"    # Ljava/lang/Void;

    .line 168
    const-string v0, "DeviceLockServiceImpl"

    const-string v1, "Device cleared "

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;->setResult(I)V

    .line 171
    return-void
.end method
