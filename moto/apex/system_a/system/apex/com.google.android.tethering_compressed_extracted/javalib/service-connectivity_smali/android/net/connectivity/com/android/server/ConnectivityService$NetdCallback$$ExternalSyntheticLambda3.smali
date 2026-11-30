.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda3;->f$0:Ljava/lang/String;

    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda3;->f$1:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda3;->f$0:Ljava/lang/String;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda3;->f$1:Z

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->$r8$lambda$5ZbHC_JJ8MEfHzQOMJtra0zusVQ(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
