.class public Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;
.super Ljava/lang/Object;
.source "WifiP2pIfaceAidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiP2pIface;


# instance fields
.field private mIfaceName:Ljava/lang/String;

.field private final mLock:Ljava/lang/Object;

.field private mWifiP2pIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;)V
    .registers 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->mLock:Ljava/lang/Object;

    .line 36
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->mWifiP2pIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;

    return-void
.end method

.method private checkIfaceAndLogFailure(Ljava/lang/String;)Z
    .registers 3

    .line 63
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->mWifiP2pIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;

    if-nez p0, :cond_1e

    .line 64
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unable to call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because iface is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiP2pIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 71
    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->mWifiP2pIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;

    .line 72
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiP2pIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 3

    .line 76
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service-specific exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiP2pIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 5

    .line 46
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 47
    :try_start_3
    const-string v1, "getName"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return-object v2

    :catchall_e
    move-exception p0

    goto :goto_31

    .line 48
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->mIfaceName:Ljava/lang/String;

    if-eqz v1, :cond_16

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_e

    return-object v1

    .line 50
    :cond_16
    :try_start_16
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->mWifiP2pIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;->getName()Ljava/lang/String;

    move-result-object v1

    .line 51
    iput-object v1, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->mIfaceName:Ljava/lang/String;
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1e} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_16 .. :try_end_1e} :catch_20
    .catchall {:try_start_16 .. :try_end_1e} :catchall_e

    .line 52
    :try_start_1e
    monitor-exit v0

    return-object v1

    :catch_20
    move-exception v1

    goto :goto_24

    :catch_22
    move-exception v1

    goto :goto_2a

    .line 56
    :goto_24
    const-string v3, "getName"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 54
    :goto_2a
    const-string v3, "getName"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 58
    :goto_2f
    monitor-exit v0

    return-object v2

    .line 59
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_1e .. :try_end_32} :catchall_e

    throw p0
.end method
