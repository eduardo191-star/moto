.class Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$1;
.super Ljava/lang/Object;
.source "EthernetNetworkFactory.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->handleOnProvisioningSuccess(Landroid/net/LinkProperties;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 2

    .line 515
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$1;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNetworkUnwanted()V
    .registers 2

    .line 519
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$1;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 521
    :cond_9
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$1;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;->getCallbacks()Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;

    move-result-object v0

    if-ne p0, v0, :cond_1b

    .line 522
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$1;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$mstop(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)V

    return-void

    .line 524
    :cond_1b
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Ignoring unwanted as we have a more modern instance"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
