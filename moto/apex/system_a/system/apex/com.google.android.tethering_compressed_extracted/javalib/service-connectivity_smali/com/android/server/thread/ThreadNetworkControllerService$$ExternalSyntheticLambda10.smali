.class public final synthetic Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Landroid/net/connectivity/android/net/thread/IOutputReceiver;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;ZLandroid/net/connectivity/android/net/thread/IOutputReceiver;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;->f$2:Z

    iput-object p4, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;->f$3:Landroid/net/connectivity/android/net/thread/IOutputReceiver;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;->f$2:Z

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;->f$3:Landroid/net/connectivity/android/net/thread/IOutputReceiver;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->$r8$lambda$9PdG7xxOCpO_NlDLhAyM-pGC8hQ(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;ZLandroid/net/connectivity/android/net/thread/IOutputReceiver;)V

    return-void
.end method
