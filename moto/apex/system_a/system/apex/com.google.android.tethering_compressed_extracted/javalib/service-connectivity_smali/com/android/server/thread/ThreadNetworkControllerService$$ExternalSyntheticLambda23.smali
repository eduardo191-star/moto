.class public final synthetic Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/android/server/thread/OperationReceiverWrapper;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda23;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda23;->f$2:Lcom/android/server/thread/OperationReceiverWrapper;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda23;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda23;->f$2:Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-static {v0, v1, p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->$r8$lambda$2MZk600z8VNm4NWs5kV61EpSaFQ(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method
