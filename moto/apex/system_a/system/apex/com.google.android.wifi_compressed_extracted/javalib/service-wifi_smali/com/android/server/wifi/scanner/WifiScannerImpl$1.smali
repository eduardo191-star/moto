.class Lcom/android/server/wifi/scanner/WifiScannerImpl$1;
.super Ljava/lang/Object;
.source "WifiScannerImpl.java"

# interfaces
.implements Lcom/android/server/wifi/scanner/WifiScannerImpl$WifiScannerImplFactory;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/Clock;Ljava/lang/String;)Lcom/android/server/wifi/scanner/WifiScannerImpl;
    .registers 14

    .line 59
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object v4

    .line 60
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiMonitor()Lcom/android/server/wifi/WifiMonitor;

    move-result-object v5

    .line 61
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object v3

    .line 62
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_20

    const/4 p0, 0x0

    return-object p0

    .line 65
    :cond_20
    new-instance p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$ScanCapabilities;-><init>()V

    invoke-virtual {v4, p4, p0}, Lcom/android/server/wifi/WifiNative;->getBgScanCapabilities(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ScanCapabilities;)Z

    move-result p0

    if-eqz p0, :cond_35

    .line 67
    new-instance v0, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;

    move-object v1, p1

    move-object v6, p2

    move-object v7, p3

    move-object v2, p4

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/scanner/HalWifiScannerImpl;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiMonitor;Landroid/os/Looper;Lcom/android/server/wifi/Clock;)V

    return-object v0

    :cond_35
    move-object v1, p1

    move-object v6, p2

    move-object v7, p3

    move-object v2, p4

    .line 70
    new-instance v0, Lcom/android/server/wifi/scanner/WificondScannerImpl;

    move-object v8, v7

    move-object v7, v6

    new-instance v6, Lcom/android/server/wifi/scanner/WificondChannelHelper;

    invoke-direct {v6, v4}, Lcom/android/server/wifi/scanner/WificondChannelHelper;-><init>(Lcom/android/server/wifi/WifiNative;)V

    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/scanner/WificondScannerImpl;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/scanner/ChannelHelper;Landroid/os/Looper;Lcom/android/server/wifi/Clock;)V

    return-object v0
.end method
