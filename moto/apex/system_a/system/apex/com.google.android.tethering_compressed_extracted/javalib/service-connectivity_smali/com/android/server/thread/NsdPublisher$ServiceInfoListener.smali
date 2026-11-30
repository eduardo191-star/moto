.class final Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;
.super Ljava/lang/Object;
.source "NsdPublisher.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$ServiceInfoCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/NsdPublisher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ServiceInfoListener"
.end annotation


# instance fields
.field private final mListenerId:I

.field private final mName:Ljava/lang/String;

.field private final mResolveServiceCallback:Lcom/android/server/thread/openthread/INsdResolveServiceCallback;

.field private final mType:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/thread/NsdPublisher;


# direct methods
.method constructor <init>(Lcom/android/server/thread/NsdPublisher;Landroid/net/nsd/NsdServiceInfo;ILcom/android/server/thread/openthread/INsdResolveServiceCallback;)V
    .registers 5

    .line 573
    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 574
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mName:Ljava/lang/String;

    .line 575
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mType:Ljava/lang/String;

    .line 576
    iput p3, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mListenerId:I

    .line 577
    iput-object p4, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mResolveServiceCallback:Lcom/android/server/thread/openthread/INsdResolveServiceCallback;

    return-void
.end method


# virtual methods
.method public onServiceInfoCallbackRegistrationFailed(I)V
    .registers 5

    .line 582
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to register service info callback. Listener ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mListenerId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", service name: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", service type: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mType:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void
.end method

.method public onServiceInfoCallbackUnregistered()V
    .registers 4

    .line 645
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The service info callback is unregistered. Listener: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 646
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmServiceInfoListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;

    move-result-object v0

    iget p0, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mListenerId:I

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public onServiceLost()V
    .registers 1

    .line 0
    return-void
.end method

.method public onServiceUpdated(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 13

    .line 596
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Service is resolved.  Listener ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mListenerId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", serviceInfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 602
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 604
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmNetworkToLinkProperties(Lcom/android/server/thread/NsdPublisher;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 605
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmNetworkToLinkProperties(Lcom/android/server/thread/NsdPublisher;)Ljava/util/Map;

    move-result-object v0

    .line 608
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkProperties;

    .line 609
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 606
    invoke-static {v0}, Landroid/system/Os;->if_nametoindex(Ljava/lang/String;)I

    move-result v0

    :goto_4c
    move v4, v0

    goto :goto_50

    :cond_4e
    const/4 v0, 0x0

    goto :goto_4c

    .line 611
    :goto_50
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_58
    :goto_58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_70

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/InetAddress;

    .line 612
    instance-of v2, v1, Ljava/net/Inet6Address;

    if-eqz v2, :cond_58

    .line 613
    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_58

    .line 616
    :cond_70
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 617
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getAttributes()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_81
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 618
    new-instance v2, Lcom/android/server/thread/openthread/DnsTxtAttribute;

    .line 619
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-direct {v2, v3, v1}, Lcom/android/server/thread/openthread/DnsTxtAttribute;-><init>(Ljava/lang/String;[B)V

    .line 620
    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_81

    .line 625
    :cond_a8
    :try_start_a8
    iget-object v2, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mResolveServiceCallback:Lcom/android/server/thread/openthread/INsdResolveServiceCallback;

    .line 626
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v3

    .line 628
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v5

    .line 629
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v6

    .line 630
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v7

    const/16 v10, 0xa

    .line 625
    invoke-interface/range {v2 .. v10}, Lcom/android/server/thread/openthread/INsdResolveServiceCallback;->onServiceResolved(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/List;I)V
    :try_end_bf
    .catch Landroid/os/RemoteException; {:try_start_a8 .. :try_end_bf} :catch_bf

    :catch_bf
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 651
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mListenerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", service name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", service type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;->mType:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
