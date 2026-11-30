.class Lcom/android/server/wifi/WifiHealthMonitor$OnNetworkUpdateListener;
.super Ljava/lang/Object;
.source "WifiHealthMonitor.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiHealthMonitor;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;)V
    .registers 2

    .line 1038
    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/WifiHealthMonitor-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;)V

    return-void
.end method


# virtual methods
.method public onNetworkAdded(Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    .line 1044
    :cond_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-static {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/WifiHealthMonitor;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object p0

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    return-void
.end method

.method public onNetworkRemoved(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    if-eqz p1, :cond_18

    .line 1049
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eqz v0, :cond_d

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_18

    .line 1054
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-static {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/WifiHealthMonitor;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object p0

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->removeNetwork(Ljava/lang/String;)V

    :cond_18
    :goto_18
    return-void
.end method
