.class public Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;
.super Ljava/lang/Object;
.source "WifiApIfaceAidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiApIface;


# instance fields
.field private mIfaceName:Ljava/lang/String;

.field private final mLock:Ljava/lang/Object;

.field private mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;)V
    .registers 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mLock:Ljava/lang/Object;

    .line 39
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    return-void
.end method

.method private checkIfaceAndLogFailure(Ljava/lang/String;)Z
    .registers 3

    .line 182
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    if-nez p0, :cond_1e

    .line 183
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unable to call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because iface is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiApIfaceAidlImpl"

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

    .line 190
    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    .line 191
    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 192
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiApIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 3

    .line 196
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service-specific exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiApIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public getBridgedInstances()Ljava/util/List;
    .registers 5

    .line 72
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 74
    :try_start_4
    const-string v2, "getBridgedInstances"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_21
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_38

    .line 75
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;->getBridgedInstances()[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_25

    .line 77
    const-string v2, "WifiApIfaceAidlImpl"

    const-string v3, "getBridgedInstances received a null array from the HAL"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1f} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1f} :catch_21
    .catchall {:try_start_10 .. :try_end_1f} :catchall_e

    .line 78
    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_e

    return-object v1

    :catch_21
    move-exception v2

    goto :goto_2b

    :catch_23
    move-exception v2

    goto :goto_31

    .line 80
    :cond_25
    :try_start_25
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_29} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_25 .. :try_end_29} :catch_21
    .catchall {:try_start_25 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return-object p0

    .line 84
    :goto_2b
    const-string v3, "getBridgedInstances"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_36

    .line 82
    :goto_31
    const-string v3, "getBridgedInstances"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 86
    :goto_36
    monitor-exit v0

    return-object v1

    .line 87
    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_29 .. :try_end_39} :catchall_e

    throw p0
.end method

.method public getName()Ljava/lang/String;
    .registers 5

    .line 49
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 50
    :try_start_3
    const-string v1, "getName"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return-object v2

    :catchall_e
    move-exception p0

    goto :goto_31

    .line 51
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mIfaceName:Ljava/lang/String;

    if-eqz v1, :cond_16

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_e

    return-object v1

    .line 53
    :cond_16
    :try_start_16
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;->getName()Ljava/lang/String;

    move-result-object v1

    .line 54
    iput-object v1, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mIfaceName:Ljava/lang/String;
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1e} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_16 .. :try_end_1e} :catch_20
    .catchall {:try_start_16 .. :try_end_1e} :catchall_e

    .line 55
    :try_start_1e
    monitor-exit v0

    return-object v1

    :catch_20
    move-exception v1

    goto :goto_24

    :catch_22
    move-exception v1

    goto :goto_2a

    .line 59
    :goto_24
    const-string v3, "getName"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 57
    :goto_2a
    const-string v3, "getName"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 61
    :goto_2f
    monitor-exit v0

    return-object v2

    .line 62
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_1e .. :try_end_32} :catchall_e

    throw p0
.end method

.method public isSetMacAddressSupported()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public resetToFactoryMacAddress()Z
    .registers 5

    .line 139
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 141
    :try_start_4
    const-string v2, "resetToFactoryMacAddress"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 142
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;->resetToFactoryMacAddress()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 143
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_22

    .line 147
    :goto_1c
    const-string v3, "resetToFactoryMacAddress"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 145
    :goto_22
    const-string v3, "resetToFactoryMacAddress"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 149
    :goto_27
    monitor-exit v0

    return v1

    .line 150
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public setCountryCode([B)Z
    .registers 5

    .line 119
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 121
    :try_start_4
    const-string v2, "setCountryCode"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 122
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;->setCountryCode([B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 123
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 127
    :goto_1c
    const-string v2, "setCountryCode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 125
    :goto_22
    const-string v2, "setCountryCode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 129
    :goto_27
    monitor-exit v0

    return v1

    .line 130
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public setMacAddress(Landroid/net/MacAddress;)Z
    .registers 5

    .line 167
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 169
    :try_start_4
    const-string v2, "setMacAddress"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 170
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    invoke-virtual {p1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p1

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;->setMacAddress([B)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_19} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_19} :catch_1c
    .catchall {:try_start_10 .. :try_end_19} :catchall_e

    const/4 p0, 0x1

    .line 171
    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    goto :goto_20

    :catch_1e
    move-exception p1

    goto :goto_26

    .line 175
    :goto_20
    const-string v2, "setMacAddress"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 173
    :goto_26
    const-string v2, "setMacAddress"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 177
    :goto_2b
    monitor-exit v0

    return v1

    .line 178
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method
