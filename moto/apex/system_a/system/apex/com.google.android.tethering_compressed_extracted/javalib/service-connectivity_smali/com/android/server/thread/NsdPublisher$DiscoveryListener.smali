.class final Lcom/android/server/thread/NsdPublisher$DiscoveryListener;
.super Ljava/lang/Object;
.source "NsdPublisher.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$DiscoveryListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/NsdPublisher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DiscoveryListener"
.end annotation


# instance fields
.field private final mDiscoverServiceCallback:Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;

.field private final mListenerId:I

.field private final mType:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/thread/NsdPublisher;


# direct methods
.method constructor <init>(Lcom/android/server/thread/NsdPublisher;ILjava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;)V
    .registers 5

    .line 497
    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 498
    iput p2, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mListenerId:I

    .line 499
    iput-object p3, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mType:Ljava/lang/String;

    .line 500
    iput-object p4, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mDiscoverServiceCallback:Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;

    return-void
.end method


# virtual methods
.method public onDiscoveryStarted(Ljava/lang/String;)V
    .registers 4

    .line 527
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Started service discovery. Listener: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onDiscoveryStopped(Ljava/lang/String;)V
    .registers 4

    .line 532
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Stopped service discovery. Listener: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 533
    iget-object p1, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {p1}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmDiscoveryListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;

    move-result-object p1

    iget p0, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mListenerId:I

    invoke-virtual {p1, p0}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 5

    .line 538
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Found service: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 540
    :try_start_15
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mDiscoverServiceCallback:Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;

    .line 541
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mType:Ljava/lang/String;

    const/4 v1, 0x1

    .line 540
    invoke-interface {v0, p1, p0, v1}, Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;->onServiceDiscovered(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_21} :catch_21

    :catch_21
    return-void
.end method

.method public onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 5

    .line 549
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Lost service: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 551
    :try_start_15
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mDiscoverServiceCallback:Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;

    .line 552
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mType:Ljava/lang/String;

    const/4 v1, 0x0

    .line 551
    invoke-interface {v0, p1, p0, v1}, Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;->onServiceDiscovered(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_21} :catch_21

    :catch_21
    return-void
.end method

.method public onStartDiscoveryFailed(Ljava/lang/String;I)V
    .registers 5

    .line 505
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to start service discovery. Error code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", listener: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    .line 511
    iget-object p1, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {p1}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmDiscoveryListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;

    move-result-object p1

    iget p0, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mListenerId:I

    invoke-virtual {p1, p0}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public onStopDiscoveryFailed(Ljava/lang/String;I)V
    .registers 5

    .line 516
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to stop service discovery. Error code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", listener: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    .line 522
    iget-object p1, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {p1}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmDiscoveryListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;

    move-result-object p1

    iget p0, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mListenerId:I

    invoke-virtual {p1, p0}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 560
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mListenerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;->mType:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
