.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda28;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda28;->f$1:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda28;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda28;->f$1:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$VLEl3hd2RhrZ3aToAIzby9vT5Uc(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
