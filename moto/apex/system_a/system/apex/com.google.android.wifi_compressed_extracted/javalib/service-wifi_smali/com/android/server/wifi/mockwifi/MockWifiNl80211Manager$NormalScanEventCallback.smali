.class Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;
.super Ljava/lang/Object;
.source "MockWifiNl80211Manager.java"

# interfaces
.implements Landroid/net/wifi/nl80211/WifiNl80211Manager$ScanEventCallback;


# instance fields
.field private mIfaceName:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;Ljava/lang/String;)V
    .registers 3

    .line 89
    iput-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p2, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;->mIfaceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onScanFailed()V
    .registers 3

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scan failed event "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MockWifiNl80211Manager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    iget-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    invoke-static {v0}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;->mIfaceName:Ljava/lang/String;

    const/4 v1, -0x1

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/WifiMonitor;->broadcastScanFailedEvent(Ljava/lang/String;I)V

    return-void
.end method

.method public onScanFailed(I)V
    .registers 4

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scan failed event: errorCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MockWifiNl80211Manager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    iget-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    invoke-static {v0}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastScanFailedEvent(Ljava/lang/String;I)V

    return-void
.end method

.method public onScanResultReady()V
    .registers 3

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scan result ready event "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MockWifiNl80211Manager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    iget-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    invoke-static {v0}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastScanResultEvent(Ljava/lang/String;)V

    return-void
.end method
