.class public final synthetic Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

.field public final synthetic f$1:Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda5;->f$1:Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda5;->f$1:Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;

    invoke-static {v0, p0}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->$r8$lambda$TzcJwjMSGY68nrw9QsEs5StTVFs(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    return-void
.end method
