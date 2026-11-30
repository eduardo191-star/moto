.class Lcom/android/server/wifi/WifiServiceImpl$ThreadStateListener;
.super Ljava/lang/Object;
.source "WifiServiceImpl.java"

# interfaces
.implements Landroid/net/thread/ThreadNetworkController$StateCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 2556
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$ThreadStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDeviceRoleChanged(I)V
    .registers 4

    .line 2559
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$ThreadStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 2560
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ThreadNetworkController.DeviceRole="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2562
    :cond_1b
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$ThreadStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiMetrics;->setLastThreadDeviceRole(I)V

    return-void
.end method

.method public onPartitionIdChanged(J)V
    .registers 3

    .line 0
    return-void
.end method
