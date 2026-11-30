.class Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;
.super Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;
.source "WifiScanningServiceImpl.java"


# instance fields
.field private mDisconnected:Z

.field final synthetic this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;)V
    .registers 6

    .line 3472
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    .line 3473
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 3469
    iput-boolean p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;->mDisconnected:Z

    .line 3476
    :try_start_8
    invoke-interface {p4}, Landroid/net/wifi/IWifiScannerListener;->asBinder()Landroid/os/IBinder;

    move-result-object p2

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {p2, p0, p1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_11} :catch_12

    return-void

    .line 3478
    :catch_12
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "can\'t register death recipient! "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiScanningService"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public cleanup()V
    .registers 2

    const/4 v0, 0x1

    .line 3490
    iput-boolean v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;->mDisconnected:Z

    .line 3491
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmPnoScanStateMachine(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->removePnoSettings(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    .line 3492
    invoke-super {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->cleanup()V

    return-void
.end method

.method public reportEvent(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;)V
    .registers 3

    .line 3483
    iget-boolean v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;->mDisconnected:Z

    if-nez v0, :cond_9

    .line 3484
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->mListener:Landroid/net/wifi/IWifiScannerListener;

    invoke-interface {p1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;->callListener(Landroid/net/wifi/IWifiScannerListener;)V

    :cond_9
    return-void
.end method
