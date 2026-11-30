.class public final synthetic Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

.field public final synthetic f$1:Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda15;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda15;->f$1:Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda15;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda15;->f$1:Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;

    invoke-static {v0, p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->$r8$lambda$2W621yRHqDJxp3C9xzThujmm1ZE(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    return-void
.end method
