.class Lcom/android/server/wifi/WifiNative$PnoScanEventCallback;
.super Ljava/lang/Object;
.source "WifiNative.java"

# interfaces
.implements Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;


# instance fields
.field private mIfaceName:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/wifi/WifiNative;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNative;Ljava/lang/String;)V
    .registers 3

    .line 710
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$PnoScanEventCallback;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 711
    iput-object p2, p0, Lcom/android/server/wifi/WifiNative$PnoScanEventCallback;->mIfaceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onScanFailed()V
    .registers 10

    .line 723
    const-string p0, "WifiNative"

    const-string v0, "Pno Scan failed event"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/16 v1, 0x2d0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 724
    invoke-static/range {v1 .. v8}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIZZZZI)V

    return-void
.end method

.method public onScanResultReady()V
    .registers 3

    .line 716
    const-string v0, "WifiNative"

    const-string v1, "Pno scan result event"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 717
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$PnoScanEventCallback;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative$PnoScanEventCallback;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiMonitor;->broadcastPnoScanResultEvent(Ljava/lang/String;)V

    .line 718
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$PnoScanEventCallback;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementPnoFoundNetworkEventCount()V

    return-void
.end method
