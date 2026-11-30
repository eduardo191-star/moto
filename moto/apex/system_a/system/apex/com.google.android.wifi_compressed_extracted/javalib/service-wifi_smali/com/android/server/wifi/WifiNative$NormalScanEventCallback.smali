.class Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;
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

    .line 684
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 685
    iput-object p2, p0, Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;->mIfaceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onScanFailed()V
    .registers 3

    .line 696
    const-string v0, "WifiNative"

    const-string v1, "Scan failed event"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;->mIfaceName:Ljava/lang/String;

    const/4 v1, -0x1

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/WifiMonitor;->broadcastScanFailedEvent(Ljava/lang/String;I)V

    return-void
.end method

.method public onScanFailed(I)V
    .registers 4

    .line 702
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scan failed event: errorCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 703
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastScanFailedEvent(Ljava/lang/String;I)V

    return-void
.end method

.method public onScanResultReady()V
    .registers 3

    .line 690
    const-string v0, "WifiNative"

    const-string v1, "Scan result ready event"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastScanResultEvent(Ljava/lang/String;)V

    return-void
.end method
