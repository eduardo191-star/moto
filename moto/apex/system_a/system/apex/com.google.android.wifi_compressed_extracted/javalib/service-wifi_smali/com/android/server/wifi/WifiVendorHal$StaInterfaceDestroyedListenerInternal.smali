.class Lcom/android/server/wifi/WifiVendorHal$StaInterfaceDestroyedListenerInternal;
.super Ljava/lang/Object;
.source "WifiVendorHal.java"

# interfaces
.implements Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;


# instance fields
.field private final mExternalListener:Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;

.field final synthetic this$0:Lcom/android/server/wifi/WifiVendorHal;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;)V
    .registers 3

    .line 265
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$StaInterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    iput-object p2, p0, Lcom/android/server/wifi/WifiVendorHal$StaInterfaceDestroyedListenerInternal;->mExternalListener:Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;

    return-void
.end method


# virtual methods
.method public onDestroyed(Ljava/lang/String;)V
    .registers 4

    .line 271
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 272
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal$StaInterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiStaIfaces(Lcom/android/server/wifi/WifiVendorHal;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_15

    .line 274
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaInterfaceDestroyedListenerInternal;->mExternalListener:Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;

    if-eqz p0, :cond_14

    .line 275
    invoke-interface {p0, p1}, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;->onDestroyed(Ljava/lang/String;)V

    :cond_14
    return-void

    :catchall_15
    move-exception p0

    .line 273
    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw p0
.end method
