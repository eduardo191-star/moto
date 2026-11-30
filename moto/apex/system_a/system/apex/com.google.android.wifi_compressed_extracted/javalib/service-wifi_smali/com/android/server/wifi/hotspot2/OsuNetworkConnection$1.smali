.class Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;
.super Landroid/content/BroadcastReceiver;
.source "OsuNetworkConnection.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)V
    .registers 2

    .line 102
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 105
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 106
    const-string v0, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_56

    .line 107
    const-string p1, "wifi_state"

    const/4 v0, 0x4

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_35

    .line 109
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmWifiEnabled(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 110
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fputmWifiEnabled(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;Z)V

    .line 111
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    move-result-object v0

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;->onWifiDisabled()V

    :cond_35
    const/4 v0, 0x3

    if-ne p1, v0, :cond_56

    .line 113
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmWifiEnabled(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Z

    move-result p1

    if-nez p1, :cond_56

    .line 114
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fputmWifiEnabled(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;Z)V

    .line 115
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    move-result-object p1

    if-eqz p1, :cond_56

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;->this$0:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->-$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;->onWifiEnabled()V

    :cond_56
    return-void
.end method
