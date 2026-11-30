.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;

.field public final synthetic f$2:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda31;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda31;->f$1:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda31;->f$2:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda31;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda31;->f$1:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda31;->f$2:Ljava/util/ArrayList;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {v0, v1, p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$akceCzrI0dFw1-_6POmKgBUki-E(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;Ljava/util/ArrayList;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
