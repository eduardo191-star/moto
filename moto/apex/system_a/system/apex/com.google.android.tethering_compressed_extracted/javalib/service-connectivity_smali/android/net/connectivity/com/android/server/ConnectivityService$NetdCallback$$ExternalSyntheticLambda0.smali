.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->$r8$lambda$Xv7YFvzaI3VONLMg1joR_u6hOiU(Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;Ljava/lang/String;)V

    return-void
.end method
