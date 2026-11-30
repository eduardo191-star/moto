.class public final synthetic Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/os/RemoteCallback$OnResultListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

.field public final synthetic f$1:Landroid/os/OutcomeReceiver;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda14;->f$1:Landroid/os/OutcomeReceiver;

    return-void
.end method


# virtual methods
.method public final onResult(Landroid/os/Bundle;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda14;->f$1:Landroid/os/OutcomeReceiver;

    invoke-static {v0, v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->$r8$lambda$xh8pSkuTpR8LTugmTYzElNDO9G8(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V

    return-void
.end method
