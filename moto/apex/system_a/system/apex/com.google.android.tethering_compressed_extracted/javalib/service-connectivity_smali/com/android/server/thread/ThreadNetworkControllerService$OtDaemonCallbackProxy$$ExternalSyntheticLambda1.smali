.class public final synthetic Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

.field public final synthetic f$1:Landroid/net/connectivity/android/net/thread/IStateCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IStateCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda1;->f$1:Landroid/net/connectivity/android/net/thread/IStateCallback;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda1;->f$1:Landroid/net/connectivity/android/net/thread/IStateCallback;

    invoke-static {v0, p0}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->$r8$lambda$9HTH28xMmwh8Roou85UVu1xH_RU(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IStateCallback;)V

    return-void
.end method
