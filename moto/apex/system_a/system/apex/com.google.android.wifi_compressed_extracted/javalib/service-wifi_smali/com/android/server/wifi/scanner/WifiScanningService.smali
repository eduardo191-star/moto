.class public Lcom/android/server/wifi/scanner/WifiScanningService;
.super Lcom/android/server/SystemService;
.source "WifiScanningService.java"


# static fields
.field static final TAG:Ljava/lang/String; = "WifiScanningService"


# instance fields
.field private final mHandlerThread:Landroid/os/HandlerThread;

.field private final mImpl:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 9

    .line 39
    new-instance v0, Landroid/net/wifi/WifiContext;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiContext;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 40
    const-string p1, "Creating wifiscanner"

    const-string v0, "WifiScanningService"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    new-instance p1, Landroid/os/HandlerThread;

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningService;->mHandlerThread:Landroid/os/HandlerThread;

    .line 42
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 43
    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    sget-object v4, Lcom/android/server/wifi/scanner/WifiScannerImpl;->DEFAULT_FACTORY:Lcom/android/server/wifi/scanner/WifiScannerImpl$WifiScannerImplFactory;

    .line 45
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Landroid/os/BatteryStatsManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroid/os/BatteryStatsManager;

    .line 46
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object v6

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/scanner/WifiScannerImpl$WifiScannerImplFactory;Landroid/os/BatteryStatsManager;Lcom/android/server/wifi/WifiInjector;)V

    iput-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningService;->mImpl:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_10

    .line 58
    const-string p1, "WifiScanningService"

    const-string v0, "Starting wifiscanner"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningService;->mImpl:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->startService()V

    :cond_10
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 51
    const-string v0, "WifiScanningService"

    const-string v1, "Publishing wifiscanner"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    const-string v0, "wifiscanner"

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningService;->mImpl:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method
