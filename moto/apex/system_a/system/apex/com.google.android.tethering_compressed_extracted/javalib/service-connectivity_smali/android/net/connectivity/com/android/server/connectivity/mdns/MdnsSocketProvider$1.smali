.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;
.super Landroid/content/BroadcastReceiver;
.source "MdnsSocketProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)V
    .registers 2

    .line 117
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 120
    const-string p1, "p2pGroupInfo"

    .line 121
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/p2p/WifiP2pGroup;

    .line 122
    const-string v0, "wifiP2pInfo"

    .line 123
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/p2p/WifiP2pInfo;

    .line 130
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmUseNetworkCallbackForLocalNetworks(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Z

    move-result v0

    if-eqz v0, :cond_20

    if-eqz p2, :cond_20

    iget-boolean v0, p2, Landroid/net/wifi/p2p/WifiP2pInfo;->isGroupOwner:Z

    if-eqz v0, :cond_20

    goto/16 :goto_b7

    .line 134
    :cond_20
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$smgetWifiP2pInterface(Landroid/net/wifi/p2p/WifiP2pGroup;Landroid/net/wifi/p2p/WifiP2pInfo;)Ljava/lang/String;

    move-result-object p1

    .line 136
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmMonitoringSockets(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Z

    move-result p2

    if-eqz p2, :cond_b8

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$mhasAllNetworksRequest(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Z

    move-result p2

    if-nez p2, :cond_36

    goto/16 :goto_b8

    .line 142
    :cond_36
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmWifiP2pTetherInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_43

    goto :goto_b7

    .line 144
    :cond_43
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmWifiP2pTetherInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_80

    if-eqz p1, :cond_77

    .line 146
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wifi p2p interface is changed from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmWifiP2pTetherInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " without null broadcast"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V

    .line 150
    :cond_77
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmWifiP2pTetherInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$mremoveTetherInterfaceSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Ljava/lang/String;)V

    .line 154
    :cond_80
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fputmWifiP2pTetherInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Ljava/lang/String;)V

    .line 157
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmTetherInterfaceSockets(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/ArrayMap;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_93

    const/4 p2, 0x1

    goto :goto_94

    :cond_93
    const/4 p2, 0x0

    :goto_94
    if-eqz p1, :cond_b7

    if-nez p2, :cond_b7

    .line 160
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmDependencies(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;

    move-result-object p2

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    .line 161
    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;->getNetworkInterfaceIndexByName(Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)I

    move-result p2

    .line 162
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$sfgetLOCAL_NET()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;

    move-result-object v1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$mcreateLPForTetheredInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Ljava/lang/String;I)Landroid/net/LinkProperties;

    move-result-object p0

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$mcreateSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;Landroid/net/LinkProperties;)V

    :cond_b7
    :goto_b7
    return-void

    .line 137
    :cond_b8
    :goto_b8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fputmWifiP2pTetherInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Ljava/lang/String;)V

    return-void
.end method
