.class public final synthetic Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

.field public final synthetic f$1:Lcom/android/server/thread/openthread/BackboneRouterState;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Lcom/android/server/thread/openthread/BackboneRouterState;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/thread/openthread/BackboneRouterState;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/thread/openthread/BackboneRouterState;

    invoke-static {v0, p0}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->$r8$lambda$SS2SZZikumTwmDBagUB4LS5w77g(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Lcom/android/server/thread/openthread/BackboneRouterState;)V

    return-void
.end method
