.class Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$PnoScanEventCallback;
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

    .line 115
    iput-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$PnoScanEventCallback;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p2, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$PnoScanEventCallback;->mIfaceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onScanFailed()V
    .registers 2

    .line 127
    const-string p0, "MockWifiNl80211Manager"

    const-string v0, "Pno Scan failed event"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onScanResultReady()V
    .registers 3

    .line 121
    const-string v0, "MockWifiNl80211Manager"

    const-string v1, "Pno scan result event"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    iget-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$PnoScanEventCallback;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    invoke-static {v0}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$PnoScanEventCallback;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastPnoScanResultEvent(Ljava/lang/String;)V

    return-void
.end method
