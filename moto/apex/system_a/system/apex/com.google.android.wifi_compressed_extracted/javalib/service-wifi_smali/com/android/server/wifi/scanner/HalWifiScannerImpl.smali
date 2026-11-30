.class public Lcom/android/server/wifi/scanner/HalWifiScannerImpl;
.super Lcom/android/server/wifi/scanner/WifiScannerImpl;
.source "HalWifiScannerImpl.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field private final mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWificondScannerDelegate:Lcom/android/server/wifi/scanner/WificondScannerImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiMonitor;Landroid/os/Looper;Lcom/android/server/wifi/Clock;)V
    .registers 17

    .line 50
    invoke-direct {p0, p2}, Lcom/android/server/wifi/scanner/WifiScannerImpl;-><init>(Ljava/lang/String;)V

    .line 51
    iput-object p4, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 52
    new-instance v6, Lcom/android/server/wifi/scanner/WificondChannelHelper;

    invoke-direct {v6, p4}, Lcom/android/server/wifi/scanner/WificondChannelHelper;-><init>(Lcom/android/server/wifi/WifiNative;)V

    iput-object v6, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    .line 53
    new-instance v0, Lcom/android/server/wifi/scanner/WificondScannerImpl;

    .line 54
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object v2

    move-object v1, p1

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/scanner/WificondScannerImpl;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/scanner/ChannelHelper;Landroid/os/Looper;Lcom/android/server/wifi/Clock;)V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWificondScannerDelegate:Lcom/android/server/wifi/scanner/WificondScannerImpl;

    return-void
.end method


# virtual methods
.method public cleanup()V
    .registers 1

    .line 66
    iget-object p0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWificondScannerDelegate:Lcom/android/server/wifi/scanner/WificondScannerImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->cleanup()V

    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 140
    iget-object p0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWificondScannerDelegate:Lcom/android/server/wifi/scanner/WificondScannerImpl;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public getChannelHelper()Lcom/android/server/wifi/scanner/ChannelHelper;
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    return-object p0
.end method

.method public getLatestBatchedScanResults(Z)[Landroid/net/wifi/WifiScanner$ScanData;
    .registers 2

    .line 119
    iget-object p1, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiNative;->getBgScanResults(Ljava/lang/String;)[Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    return-object p0
.end method

.method public getLatestSingleScanResults()Landroid/net/wifi/WifiScanner$ScanData;
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWificondScannerDelegate:Lcom/android/server/wifi/scanner/WificondScannerImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->getLatestSingleScanResults()Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    return-object p0
.end method

.method public getScanCapabilities(Lcom/android/server/wifi/WifiNative$ScanCapabilities;)Z
    .registers 3

    .line 71
    iget-object v0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 72
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object p0

    .line 71
    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiNative;->getBgScanCapabilities(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ScanCapabilities;)Z

    move-result p0

    return p0
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .registers 3

    .line 60
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unknown message received: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HalWifiScannerImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0
.end method

.method public isHwPnoSupported(Z)Z
    .registers 2

    .line 135
    iget-object p0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWificondScannerDelegate:Lcom/android/server/wifi/scanner/WificondScannerImpl;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->isHwPnoSupported(Z)Z

    move-result p0

    return p0
.end method

.method public resetHwPnoList()Z
    .registers 1

    .line 130
    iget-object p0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWificondScannerDelegate:Lcom/android/server/wifi/scanner/WificondScannerImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->resetHwPnoList()Z

    move-result p0

    return p0
.end method

.method public setHwPnoList(Lcom/android/server/wifi/WifiNative$PnoSettings;Lcom/android/server/wifi/WifiNative$PnoEventHandler;)Z
    .registers 3

    .line 125
    iget-object p0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWificondScannerDelegate:Lcom/android/server/wifi/scanner/WificondScannerImpl;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->setHwPnoList(Lcom/android/server/wifi/WifiNative$PnoSettings;Lcom/android/server/wifi/WifiNative$PnoEventHandler;)Z

    move-result p0

    return p0
.end method

.method public startBatchedScan(Lcom/android/server/wifi/WifiNative$ScanSettings;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)Z
    .registers 4

    if-eqz p1, :cond_10

    if-nez p2, :cond_5

    goto :goto_10

    .line 98
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 99
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object p0

    .line 98
    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/wifi/WifiNative;->startBgScan(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ScanSettings;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)Z

    move-result p0

    return p0

    .line 94
    :cond_10
    :goto_10
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid arguments for startBatched: settings="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ",eventHandler="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HalWifiScannerImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public startSingleScan(Lcom/android/server/wifi/WifiNative$ScanSettings;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)Z
    .registers 3

    .line 82
    iget-object p0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWificondScannerDelegate:Lcom/android/server/wifi/scanner/WificondScannerImpl;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->startSingleScan(Lcom/android/server/wifi/WifiNative$ScanSettings;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)Z

    move-result p0

    return p0
.end method

.method public stopBatchedScan()V
    .registers 2

    .line 104
    iget-object v0, p0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->stopBgScan(Ljava/lang/String;)V

    return-void
.end method
