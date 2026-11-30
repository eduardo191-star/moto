.class Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "OsuNetworkConnection.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)V
    .registers 2

    .line 241
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;Lcom/android/server/wifi/hotspot2/OsuNetworkConnection-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;-><init>(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .registers 6

    .line 244
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmWifiManager(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Landroid/net/wifi/WifiManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 245
    const-string v1, "PasspointOsuNetworkConnection"

    if-nez v0, :cond_14

    .line 246
    const-string p0, "wifiInfo is not valid"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 249
    :cond_14
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmNetworkId(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)I

    move-result v2

    if-ltz v2, :cond_35

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmNetworkId(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)I

    move-result v2

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v3

    if-eq v2, v3, :cond_29

    goto :goto_35

    .line 254
    :cond_29
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0, p1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fputmNetwork(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;Landroid/net/Network;)V

    .line 255
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fputmConnected(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;Z)V

    return-void

    .line 250
    :cond_35
    :goto_35
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Irrelevant network available notification for netId: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 251
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 250
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .registers 6

    .line 260
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Z

    move-result v0

    const-string v1, "PasspointOsuNetworkConnection"

    if-eqz v0, :cond_27

    .line 261
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onLinkPropertiesChanged for network="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isProvisioned?"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 262
    invoke-virtual {p2}, Landroid/net/LinkProperties;->isProvisioned()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 261
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    :cond_27
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmNetwork(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Landroid/net/Network;

    move-result-object v0

    if-nez v0, :cond_35

    .line 265
    const-string p0, "ignore onLinkPropertyChanged event for null network"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 268
    :cond_35
    invoke-virtual {p2}, Landroid/net/LinkProperties;->isProvisioned()Z

    move-result p2

    if-eqz p2, :cond_4c

    .line 269
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {p2}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    move-result-object p2

    if-eqz p2, :cond_4c

    .line 270
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;->onConnected(Landroid/net/Network;)V

    :cond_4c
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 5

    .line 287
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Z

    move-result v0

    const-string v1, "PasspointOsuNetworkConnection"

    if-eqz v0, :cond_1b

    .line 288
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onLost "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmNetwork(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Landroid/net/Network;

    move-result-object v0

    if-eq p1, v0, :cond_29

    .line 291
    const-string p0, "Irrelevant network lost notification"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 294
    :cond_29
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    move-result-object p1

    if-eqz p1, :cond_3a

    .line 295
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;->onDisconnected()V

    :cond_3a
    return-void
.end method

.method public onUnavailable()V
    .registers 3

    .line 277
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 278
    const-string v0, "PasspointOsuNetworkConnection"

    const-string v1, "onUnvailable "

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    :cond_f
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 281
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;->onTimeOut()V

    :cond_20
    return-void
.end method
