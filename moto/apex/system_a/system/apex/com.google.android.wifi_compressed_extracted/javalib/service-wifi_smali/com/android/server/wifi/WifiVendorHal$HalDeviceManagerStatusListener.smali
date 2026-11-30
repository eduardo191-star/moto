.class public Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;
.super Ljava/lang/Object;
.source "WifiVendorHal.java"

# interfaces
.implements Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiVendorHal;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiVendorHal;)V
    .registers 2

    .line 1981
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStatusChanged()V
    .registers 6

    .line 1984
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmHalDeviceManager(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/HalDeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/HalDeviceManager;->isReady()Z

    move-result v0

    .line 1985
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmHalDeviceManager(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/HalDeviceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/HalDeviceManager;->isStarted()Z

    move-result v1

    .line 1987
    iget-object v2, p0, Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v2, v2, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Device Manager onStatusChanged. isReady(): "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", isStarted(): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Lcom/android/server/wifi/WifiLog;->i(Ljava/lang/String;)V

    if-nez v0, :cond_4b

    .line 1992
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1993
    :try_start_36
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$mclearState(Lcom/android/server/wifi/WifiVendorHal;)V

    .line 1994
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmDeathEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$VendorHalDeathEventHandler;

    move-result-object p0

    .line 1995
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_36 .. :try_end_42} :catchall_48

    if-eqz p0, :cond_4b

    .line 1997
    invoke-interface {p0}, Lcom/android/server/wifi/WifiNative$VendorHalDeathEventHandler;->onDeath()V

    return-void

    :catchall_48
    move-exception p0

    .line 1995
    :try_start_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_48

    throw p0

    :cond_4b
    return-void
.end method
