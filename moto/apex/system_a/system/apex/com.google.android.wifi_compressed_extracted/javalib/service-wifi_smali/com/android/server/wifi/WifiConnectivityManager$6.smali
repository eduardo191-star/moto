.class Lcom/android/server/wifi/WifiConnectivityManager$6;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConnectivityManager$ConnectHandler;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;

.field final synthetic val$clientModeManager:Lcom/android/server/wifi/ClientModeManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 3

    .line 1929
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$6;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$6;->val$clientModeManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public triggerConnectWhenConnected(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 4

    .line 1943
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$6;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$6;->val$clientModeManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-static {p1, p0, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerConnectToNetworkUsingCmm(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void
.end method

.method public triggerConnectWhenDisconnected(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 4

    .line 1934
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$6;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$6;->val$clientModeManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-static {v0, p0, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerConnectToNetworkUsingCmm(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void
.end method

.method public triggerRoamWhenConnected(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 4

    .line 1952
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$6;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$6;->val$clientModeManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-static {p1, p0, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerRoamToNetworkUsingCmm(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void
.end method
