.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field public final synthetic f$1:Landroid/net/NetworkRequest;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/NetworkRequest;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda33;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda33;->f$1:Landroid/net/NetworkRequest;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda33;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda33;->f$1:Landroid/net/NetworkRequest;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$e-9J_TdIGSCFFRayvQtaJRvpvvE(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/NetworkRequest;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
