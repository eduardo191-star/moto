.class Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1;
.super Ljava/lang/Object;
.source "WifiScanningServiceImpl.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;


# direct methods
.method public static synthetic $r8$lambda$b6rIsx6xUQWdQF3TKVkpzBme97M(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1;->lambda$binderDied$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V
    .registers 2

    .line 3315
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$binderDied$0()V
    .registers 3

    .line 3320
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    iget-object v0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$misVerboseLoggingEnabled(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 3321
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "binder died: client listener: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    iget-object v1, v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->mListener:Landroid/net/wifi/IWifiScannerListener;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiScanningService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3323
    :cond_21
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->cleanup()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 3318
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    iget-object v0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo$1;)V

    const-string p0, "WifiScanningService#binderDied"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method
