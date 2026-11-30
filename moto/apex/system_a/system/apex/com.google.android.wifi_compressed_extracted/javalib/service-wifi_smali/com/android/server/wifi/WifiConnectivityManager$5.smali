.class Lcom/android/server/wifi/WifiConnectivityManager$5;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConnectivityManager$ConnectHandler;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;

.field final synthetic val$primaryManager:Lcom/android/server/wifi/ClientModeManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 3

    .line 1809
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->val$primaryManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public triggerConnectWhenConnected(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 5

    .line 1826
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementWifiToWifiSwitchTriggerCount()V

    .line 1836
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    if-nez p1, :cond_24

    iget p1, p2, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    if-nez p1, :cond_24

    .line 1838
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->val$primaryManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-static {p1, v0, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerConnectToNetworkUsingCmm(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    .line 1842
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    sget-object p1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->stopAllClientModeManagersInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    return-void

    .line 1847
    :cond_24
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerConnectToNetworkUsingMbbIfAvailable(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void
.end method

.method public triggerConnectWhenDisconnected(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 5

    .line 1814
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->val$primaryManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-static {v0, v1, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerConnectToNetworkUsingCmm(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    .line 1817
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    sget-object p1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->stopAllClientModeManagersInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    return-void
.end method

.method public triggerRoamWhenConnected(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 5

    .line 1855
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->val$primaryManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-static {p1, v0, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerRoamToNetworkUsingCmm(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    .line 1859
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$5;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    sget-object p1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->stopAllClientModeManagersInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    return-void
.end method
