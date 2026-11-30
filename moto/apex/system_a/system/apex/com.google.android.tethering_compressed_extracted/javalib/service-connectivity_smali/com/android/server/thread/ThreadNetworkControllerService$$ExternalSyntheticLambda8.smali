.class public final synthetic Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

.field public final synthetic f$1:Landroid/net/thread/ThreadConfiguration;

.field public final synthetic f$2:Landroid/net/connectivity/android/net/thread/IOperationReceiver;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ThreadConfiguration;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda8;->f$1:Landroid/net/thread/ThreadConfiguration;

    iput-object p3, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda8;->f$2:Landroid/net/connectivity/android/net/thread/IOperationReceiver;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda8;->f$1:Landroid/net/thread/ThreadConfiguration;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda8;->f$2:Landroid/net/connectivity/android/net/thread/IOperationReceiver;

    invoke-static {v0, v1, p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->$r8$lambda$nba9vBvKCt2f19q4YELAkg59v4M(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ThreadConfiguration;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method
