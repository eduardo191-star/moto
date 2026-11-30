.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;
.super Ljava/lang/Object;
.source "MdnsSocketProvider.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetLinkMessageProcessor"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)V
    .registers 2

    .line 316
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)V

    return-void
.end method


# virtual methods
.method public addOrUpdateInterfaceAddress(ILandroid/net/LinkAddress;)V
    .registers 5

    .line 323
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmIfaceIdxToLinkProperties(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkProperties;

    if-nez v0, :cond_1c

    .line 325
    new-instance v0, Landroid/net/LinkProperties;

    invoke-direct {v0}, Landroid/net/LinkProperties;-><init>()V

    .line 326
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmIfaceIdxToLinkProperties(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 328
    :cond_1c
    invoke-virtual {v0, p2}, Landroid/net/LinkProperties;->addLinkAddress(Landroid/net/LinkAddress;)Z

    move-result p2

    if-nez p2, :cond_23

    return-void

    .line 333
    :cond_23
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object p2

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$mmaybeUpdateTetheringSocketAddress(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;ILjava/util/List;)V

    return-void
.end method

.method public deleteInterfaceAddress(ILandroid/net/LinkAddress;)V
    .registers 5

    .line 340
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmIfaceIdxToLinkProperties(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkProperties;

    if-eqz v0, :cond_26

    .line 342
    invoke-virtual {v0, p2}, Landroid/net/LinkProperties;->removeLinkAddress(Landroid/net/LinkAddress;)Z

    move-result p2

    .line 343
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 344
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmIfaceIdxToLinkProperties(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_27

    :cond_26
    const/4 p2, 0x0

    :cond_27
    :goto_27
    if-eqz v0, :cond_35

    if-nez p2, :cond_2c

    goto :goto_35

    .line 351
    :cond_2c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object p2

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$mmaybeUpdateTetheringSocketAddress(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;ILjava/util/List;)V

    :cond_35
    :goto_35
    return-void
.end method
