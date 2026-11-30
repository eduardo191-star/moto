.class public final synthetic Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/os/RemoteCallback$OnResultListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

.field public final synthetic f$1:Landroid/os/OutcomeReceiver;

.field public final synthetic f$2:Landroid/os/RemoteCallback$OnResultListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda19;->f$1:Landroid/os/OutcomeReceiver;

    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda19;->f$2:Landroid/os/RemoteCallback$OnResultListener;

    return-void
.end method


# virtual methods
.method public final onResult(Landroid/os/Bundle;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda19;->f$1:Landroid/os/OutcomeReceiver;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda19;->f$2:Landroid/os/RemoteCallback$OnResultListener;

    invoke-static {v0, v1, v2, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->$r8$lambda$1pyCfmw04yH3GM2tFTW2frry-nk(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;Landroid/os/Bundle;)V

    return-void
.end method
