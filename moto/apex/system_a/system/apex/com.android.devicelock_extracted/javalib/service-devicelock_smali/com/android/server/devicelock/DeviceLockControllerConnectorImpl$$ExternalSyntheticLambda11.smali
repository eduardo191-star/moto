.class public final synthetic Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

.field public final synthetic f$1:Landroid/os/OutcomeReceiver;

.field public final synthetic f$2:Ljava/util/concurrent/Callable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Ljava/util/concurrent/Callable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda11;->f$1:Landroid/os/OutcomeReceiver;

    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda11;->f$2:Ljava/util/concurrent/Callable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda11;->f$1:Landroid/os/OutcomeReceiver;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda11;->f$2:Ljava/util/concurrent/Callable;

    invoke-static {v0, v1, v2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->$r8$lambda$OxZYkQ907DNxLXWebIa5Si9amoQ(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Ljava/util/concurrent/Callable;)V

    return-void
.end method
