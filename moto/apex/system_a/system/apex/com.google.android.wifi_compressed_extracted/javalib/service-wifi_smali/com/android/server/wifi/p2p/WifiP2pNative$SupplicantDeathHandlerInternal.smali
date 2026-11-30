.class Lcom/android/server/wifi/p2p/WifiP2pNative$SupplicantDeathHandlerInternal;
.super Ljava/lang/Object;
.source "WifiP2pNative.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pNative;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$SupplicantDeathHandlerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pNative;Lcom/android/server/wifi/p2p/WifiP2pNative-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pNative$SupplicantDeathHandlerInternal;-><init>(Lcom/android/server/wifi/p2p/WifiP2pNative;)V

    return-void
.end method


# virtual methods
.method public onDeath()V
    .registers 3

    .line 90
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$SupplicantDeathHandlerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmP2pIface(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v0

    if-eqz v0, :cond_29

    .line 91
    const-string v0, "WifiP2pNative"

    const-string v1, "wpa_supplicant died. Cleaning up internal state."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$SupplicantDeathHandlerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmInterfaceDestroyedListener(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$SupplicantDeathHandlerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmP2pIface(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->teardownAndInvalidate(Ljava/lang/String;)V

    .line 93
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$SupplicantDeathHandlerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSupplicantCrashes()V

    :cond_29
    return-void
.end method
