.class Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$9;
.super Ljava/lang/Object;
.source "DeviceLockControllerConnectorImpl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->onAppCrashed(ZLandroid/os/OutcomeReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

.field final synthetic val$isKiosk:Z

.field final synthetic val$remoteCallback:Landroid/os/RemoteCallback;


# direct methods
.method constructor <init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;ZLandroid/os/RemoteCallback;)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 475
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$9;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    iput-boolean p2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$9;->val$isKiosk:Z

    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$9;->val$remoteCallback:Landroid/os/RemoteCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 475
    invoke-virtual {p0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$9;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 479
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$9;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmDeviceLockControllerService(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Lcom/android/devicelockcontroller/IDeviceLockControllerService;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$9;->val$isKiosk:Z

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$9;->val$remoteCallback:Landroid/os/RemoteCallback;

    invoke-interface {v0, v1, v2}, Lcom/android/devicelockcontroller/IDeviceLockControllerService;->onAppCrashed(ZLandroid/os/RemoteCallback;)V

    .line 480
    const/4 v0, 0x0

    return-object v0
.end method
