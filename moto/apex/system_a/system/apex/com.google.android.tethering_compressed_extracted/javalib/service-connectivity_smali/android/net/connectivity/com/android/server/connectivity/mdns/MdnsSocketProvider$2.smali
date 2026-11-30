.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "MdnsSocketProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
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

    .line 201
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 4

    .line 212
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmUseNetworkCallbackForLocalNetworks(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Z

    move-result v0

    if-nez v0, :cond_12

    const/16 v0, 0x24

    .line 213
    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_12

    :cond_11
    return-void

    .line 214
    :cond_12
    :goto_12
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmActiveNetworkCapabilities(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/ArrayMap;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .registers 4

    .line 224
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmActiveNetworkCapabilities(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 225
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$mhandleLinkPropertiesChanged(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/Network;Landroid/net/LinkProperties;)V

    :cond_11
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 3

    .line 204
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmActiveNetworksLinkProperties(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmActiveNetworkCapabilities(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$mremoveNetworkSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/Network;)V

    return-void
.end method
