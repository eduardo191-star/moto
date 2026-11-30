.class Lcom/android/server/thread/NsdPublisher$HostInfoListener;
.super Ljava/lang/Object;
.source "NsdPublisher.java"

# interfaces
.implements Landroid/net/DnsResolver$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/NsdPublisher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "HostInfoListener"
.end annotation


# instance fields
.field private final mCancellationSignal:Landroid/os/CancellationSignal;

.field private final mHostname:Ljava/lang/String;

.field private final mListenerId:I

.field private final mResolveHostCallback:Lcom/android/server/thread/openthread/INsdResolveHostCallback;

.field final synthetic this$0:Lcom/android/server/thread/NsdPublisher;


# direct methods
.method constructor <init>(Lcom/android/server/thread/NsdPublisher;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;Landroid/os/CancellationSignal;I)V
    .registers 6

    .line 665
    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 666
    iput-object p2, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mHostname:Ljava/lang/String;

    .line 667
    iput-object p3, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mResolveHostCallback:Lcom/android/server/thread/openthread/INsdResolveHostCallback;

    .line 668
    iput-object p4, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 669
    iput p5, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mListenerId:I

    return-void
.end method


# virtual methods
.method cancel()V
    .registers 2

    .line 723
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 724
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmHostInfoListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;

    move-result-object v0

    iget p0, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mListenerId:I

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public bridge synthetic onAnswer(Ljava/lang/Object;I)V
    .registers 3

    .line 655
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->onAnswer(Ljava/util/List;I)V

    return-void
.end method

.method public onAnswer(Ljava/util/List;I)V
    .registers 6

    .line 674
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/NsdPublisher;)V

    .line 676
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Host is resolved. Listener ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mListenerId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", hostname: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mHostname:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", addresses: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", return code: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 686
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 687
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InetAddress;

    .line 688
    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 691
    :cond_53
    :try_start_53
    iget-object p1, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mResolveHostCallback:Lcom/android/server/thread/openthread/INsdResolveHostCallback;

    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mHostname:Ljava/lang/String;

    invoke-interface {p1, v0, p2}, Lcom/android/server/thread/openthread/INsdResolveHostCallback;->onHostResolved(Ljava/lang/String;Ljava/util/List;)V
    :try_end_5a
    .catch Landroid/os/RemoteException; {:try_start_53 .. :try_end_5a} :catch_5a

    .line 695
    :catch_5a
    iget-object p1, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {p1}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmHostInfoListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;

    move-result-object p1

    iget p0, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mListenerId:I

    invoke-virtual {p1, p0}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public onError(Landroid/net/DnsResolver$DnsException;)V
    .registers 5

    .line 700
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/NsdPublisher;)V

    .line 702
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to resolve host. Listener ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mListenerId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", hostname: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mHostname:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 709
    invoke-virtual {p1}, Landroid/net/DnsResolver$DnsException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 702
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 711
    :try_start_32
    iget-object p1, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mResolveHostCallback:Lcom/android/server/thread/openthread/INsdResolveHostCallback;

    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mHostname:Ljava/lang/String;

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-interface {p1, v0, v1}, Lcom/android/server/thread/openthread/INsdResolveHostCallback;->onHostResolved(Ljava/lang/String;Ljava/util/List;)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_3b} :catch_3b

    .line 715
    :catch_3b
    iget-object p1, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {p1}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmHostInfoListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;

    move-result-object p1

    iget p0, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mListenerId:I

    invoke-virtual {p1, p0}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 719
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mListenerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hostname: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->mHostname:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
