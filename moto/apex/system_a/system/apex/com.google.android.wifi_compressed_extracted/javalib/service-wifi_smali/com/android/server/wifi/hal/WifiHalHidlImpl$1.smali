.class Lcom/android/server/wifi/hal/WifiHalHidlImpl$1;
.super Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification$Stub;
.source "WifiHalHidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V
    .registers 2

    .line 358
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$1;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onRegistration(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 8

    .line 361
    const-string v0, "IWifi registration notification: fqName="

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$1;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 362
    :try_start_9
    const-string v2, "WifiHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", name="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", preexisting="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$1;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$minitWifiIfNecessaryLocked(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V

    .line 365
    monitor-exit v1

    return-void

    :catchall_31
    move-exception p0

    monitor-exit v1
    :try_end_33
    .catchall {:try_start_9 .. :try_end_33} :catchall_31

    throw p0
.end method
