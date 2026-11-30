.class Lcom/android/server/wifi/WifiServiceImpl$UwbAdapterStateListener;
.super Ljava/lang/Object;
.source "WifiServiceImpl.java"

# interfaces
.implements Landroid/uwb/UwbManager$AdapterStateCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 2545
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$UwbAdapterStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStateChanged(II)V
    .registers 4

    .line 2548
    iget-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$UwbAdapterStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiServiceImpl;)Z

    move-result p2

    if-eqz p2, :cond_1b

    .line 2549
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "UwbManager.AdapterState="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiService"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2551
    :cond_1b
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$UwbAdapterStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiMetrics;->setLastUwbState(I)V

    return-void
.end method
