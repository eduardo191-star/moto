.class Landroid/net/connectivity/com/android/server/NsdService$DiscoveryListener;
.super Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DiscoveryListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/NsdService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/String;)V
    .registers 5

    .line 382
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    .line 383
    invoke-direct {p0, p2, p3, p4}, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;-><init>(IILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onDiscoveryQuerySent(Ljava/util/List;I)V
    .registers 5

    .line 405
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object p1

    iget p2, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mTransactionId:I

    new-instance v0, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;

    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;-><init>(I)V

    const/16 p0, 0x17

    const/16 v1, 0x3e8

    invoke-virtual {p1, p0, p2, v1, v0}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onServiceNameDiscovered(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V
    .registers 6

    .line 389
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    iget v1, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mTransactionId:I

    new-instance v2, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;

    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    invoke-direct {v2, p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;-><init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V

    const/16 p0, 0x17

    const/4 p1, 0x4

    invoke-virtual {v0, p0, v1, p1, v2}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onServiceNameRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V
    .registers 6

    .line 397
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    iget v1, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mTransactionId:I

    new-instance v2, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;

    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    invoke-direct {v2, p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;-><init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V

    const/16 p0, 0x17

    const/4 p1, 0x5

    invoke-virtual {v0, p0, v1, p1, v2}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 412
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->getListenedServiceType()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "DiscoveryListener: serviceType=%s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
