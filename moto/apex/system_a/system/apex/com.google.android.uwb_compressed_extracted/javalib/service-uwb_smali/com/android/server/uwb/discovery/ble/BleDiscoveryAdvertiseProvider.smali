.class public Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;
.super Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider;
.source "BleDiscoveryAdvertiseProvider.java"


# instance fields
.field private mAdvertiseInfo:Lcom/android/server/uwb/discovery/info/AdvertiseInfo;

.field private mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

.field private mBluetoothManager:Landroid/bluetooth/BluetoothManager;

.field private final mContext:Landroid/content/Context;

.field private mDiscoveryAdvertiseCallback:Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider$DiscoveryAdvertiseCallback;

.field private final mExecutor:Ljava/util/concurrent/Executor;


# direct methods
.method static bridge synthetic -$$Nest$fgetmExecutor(Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;)Ljava/util/concurrent/Executor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mprocessAdvertiseFailed(Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->processAdvertiseFailed(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/AttributionSource;Landroid/content/Context;Ljava/util/concurrent/Executor;Lcom/android/server/uwb/discovery/info/AdvertiseInfo;Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider$DiscoveryAdvertiseCallback;)V
    .registers 7

    .line 71
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider;-><init>()V

    .line 51
    new-instance v0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1;-><init>(Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;)V

    iput-object v0, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

    .line 72
    iput-object p3, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mExecutor:Ljava/util/concurrent/Executor;

    .line 73
    iput-object p4, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mAdvertiseInfo:Lcom/android/server/uwb/discovery/info/AdvertiseInfo;

    .line 74
    iput-object p5, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mDiscoveryAdvertiseCallback:Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider$DiscoveryAdvertiseCallback;

    .line 76
    new-instance p3, Landroid/content/ContextParams$Builder;

    invoke-direct {p3}, Landroid/content/ContextParams$Builder;-><init>()V

    .line 79
    invoke-virtual {p3, p1}, Landroid/content/ContextParams$Builder;->setNextAttributionSource(Landroid/content/AttributionSource;)Landroid/content/ContextParams$Builder;

    move-result-object p1

    .line 80
    invoke-virtual {p1}, Landroid/content/ContextParams$Builder;->build()Landroid/content/ContextParams;

    move-result-object p1

    .line 77
    invoke-virtual {p2, p1}, Landroid/content/Context;->createContext(Landroid/content/ContextParams;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mContext:Landroid/content/Context;

    .line 81
    const-class p2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothManager;

    iput-object p1, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    return-void
.end method

.method private getAdvertiseData()Landroid/bluetooth/le/AdvertiseData;
    .registers 2

    .line 169
    new-instance p0, Landroid/bluetooth/le/AdvertiseData$Builder;

    invoke-direct {p0}, Landroid/bluetooth/le/AdvertiseData$Builder;-><init>()V

    const/4 v0, 0x0

    .line 170
    invoke-virtual {p0, v0}, Landroid/bluetooth/le/AdvertiseData$Builder;->setIncludeDeviceName(Z)Landroid/bluetooth/le/AdvertiseData$Builder;

    move-result-object p0

    .line 171
    invoke-virtual {p0, v0}, Landroid/bluetooth/le/AdvertiseData$Builder;->setIncludeTxPowerLevel(Z)Landroid/bluetooth/le/AdvertiseData$Builder;

    move-result-object p0

    sget-object v0, Lcom/android/server/uwb/discovery/ble/UuidConstants;->FIRA_CP_PARCEL_UUID:Landroid/os/ParcelUuid;

    .line 172
    invoke-virtual {p0, v0}, Landroid/bluetooth/le/AdvertiseData$Builder;->addServiceUuid(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/AdvertiseData$Builder;

    move-result-object p0

    .line 173
    invoke-virtual {p0}, Landroid/bluetooth/le/AdvertiseData$Builder;->build()Landroid/bluetooth/le/AdvertiseData;

    move-result-object p0

    return-object p0
.end method

.method private getAdvertisingSetParameters()Landroid/bluetooth/le/AdvertisingSetParameters;
    .registers 3

    .line 151
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mAdvertiseInfo:Lcom/android/server/uwb/discovery/info/AdvertiseInfo;

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/AdvertiseInfo;->advertisingSetParameters:Landroid/bluetooth/le/AdvertisingSetParameters;

    const/4 v0, 0x1

    if-eqz p0, :cond_4d

    .line 153
    new-instance v1, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    invoke-direct {v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;-><init>()V

    .line 154
    invoke-virtual {v1, v0}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setConnectable(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    .line 155
    invoke-virtual {p0}, Landroid/bluetooth/le/AdvertisingSetParameters;->includeTxPower()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setIncludeTxPower(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    .line 156
    invoke-virtual {p0}, Landroid/bluetooth/le/AdvertisingSetParameters;->getInterval()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setInterval(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    .line 157
    invoke-virtual {p0}, Landroid/bluetooth/le/AdvertisingSetParameters;->isLegacy()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setLegacyMode(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    .line 158
    invoke-virtual {p0}, Landroid/bluetooth/le/AdvertisingSetParameters;->getPrimaryPhy()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setPrimaryPhy(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    .line 159
    invoke-virtual {p0}, Landroid/bluetooth/le/AdvertisingSetParameters;->isScannable()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setScannable(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    .line 160
    invoke-virtual {p0}, Landroid/bluetooth/le/AdvertisingSetParameters;->getSecondaryPhy()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setSecondaryPhy(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    .line 161
    invoke-virtual {p0}, Landroid/bluetooth/le/AdvertisingSetParameters;->getTxPowerLevel()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setTxPowerLevel(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object p0

    .line 162
    invoke-virtual {p0}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->build()Landroid/bluetooth/le/AdvertisingSetParameters;

    move-result-object p0

    return-object p0

    .line 165
    :cond_4d
    new-instance p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    invoke-direct {p0}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;-><init>()V

    invoke-virtual {p0, v0}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setConnectable(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->build()Landroid/bluetooth/le/AdvertisingSetParameters;

    move-result-object p0

    return-object p0
.end method

.method private getBleAdvertiser()Landroid/bluetooth/le/BluetoothLeAdvertiser;
    .registers 1

    .line 130
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    if-nez p0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 134
    :cond_a
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeAdvertiser()Landroid/bluetooth/le/BluetoothLeAdvertiser;

    move-result-object p0

    return-object p0
.end method

.method private getScanResponse()Landroid/bluetooth/le/AdvertiseData;
    .registers 5

    .line 177
    new-instance v0, Landroid/bluetooth/le/AdvertiseData$Builder;

    invoke-direct {v0}, Landroid/bluetooth/le/AdvertiseData$Builder;-><init>()V

    const/4 v1, 0x0

    .line 179
    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertiseData$Builder;->setIncludeDeviceName(Z)Landroid/bluetooth/le/AdvertiseData$Builder;

    move-result-object v0

    .line 180
    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertiseData$Builder;->setIncludeTxPowerLevel(Z)Landroid/bluetooth/le/AdvertiseData$Builder;

    move-result-object v0

    sget-object v2, Lcom/android/server/uwb/discovery/ble/UuidConstants;->FIRA_CP_PARCEL_UUID:Landroid/os/ParcelUuid;

    .line 181
    invoke-virtual {v0, v2}, Landroid/bluetooth/le/AdvertiseData$Builder;->addServiceUuid(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/AdvertiseData$Builder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mAdvertiseInfo:Lcom/android/server/uwb/discovery/info/AdvertiseInfo;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    .line 184
    invoke-static {v3, v1}, Lcom/android/server/uwb/discovery/ble/DiscoveryAdvertisement;->toBytes(Lcom/android/server/uwb/discovery/ble/DiscoveryAdvertisement;Z)[B

    move-result-object v1

    .line 182
    invoke-virtual {v0, v2, v1}, Landroid/bluetooth/le/AdvertiseData$Builder;->addServiceData(Landroid/os/ParcelUuid;[B)Landroid/bluetooth/le/AdvertiseData$Builder;

    .line 188
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mAdvertiseInfo:Lcom/android/server/uwb/discovery/info/AdvertiseInfo;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v3
.end method

.method private processAdvertiseFailed(I)V
    .registers 3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_b

    if-nez p1, :cond_6

    goto :goto_b

    .line 147
    :cond_6
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mDiscoveryAdvertiseCallback:Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider$DiscoveryAdvertiseCallback;

    invoke-interface {p0, p1}, Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider$DiscoveryAdvertiseCallback;->onDiscoveryFailed(I)V

    :cond_b
    :goto_b
    return-void
.end method


# virtual methods
.method public start()Z
    .registers 11

    .line 86
    invoke-super {p0}, Lcom/android/server/uwb/discovery/DiscoveryProvider;->start()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 89
    :cond_8
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->getBleAdvertiser()Landroid/bluetooth/le/BluetoothLeAdvertiser;

    move-result-object v2

    .line 90
    const-string v9, "BleDiscoveryAdvertiseProvider"

    if-nez v2, :cond_16

    .line 91
    const-string p0, "startAdvertise failed due to BluetoothLeAdvertiser is null."

    invoke-static {v9, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 97
    :cond_16
    :try_start_16
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->getAdvertisingSetParameters()Landroid/bluetooth/le/AdvertisingSetParameters;

    move-result-object v3

    .line 98
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->getAdvertiseData()Landroid/bluetooth/le/AdvertiseData;

    move-result-object v4

    .line 99
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->getScanResponse()Landroid/bluetooth/le/AdvertiseData;

    move-result-object v5

    iget-object v8, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 96
    invoke-virtual/range {v2 .. v8}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertisingSetCallback;)V
    :try_end_29
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_29} :catch_2d

    const/4 v0, 0x1

    .line 108
    iput-boolean v0, p0, Lcom/android/server/uwb/discovery/DiscoveryProvider;->mStarted:Z

    return v0

    :catch_2d
    move-exception v0

    move-object p0, v0

    .line 104
    const-string v0, "startAdvertise failed."

    invoke-static {v9, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method public stop()Z
    .registers 4

    .line 114
    invoke-super {p0}, Lcom/android/server/uwb/discovery/DiscoveryProvider;->stop()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 117
    :cond_8
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->getBleAdvertiser()Landroid/bluetooth/le/BluetoothLeAdvertiser;

    move-result-object v0

    if-nez v0, :cond_16

    .line 119
    const-string p0, "BleDiscoveryAdvertiseProvider"

    const-string v0, "stopAdvertise failed due to BluetoothLeAdvertiser is null."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 123
    :cond_16
    iget-object v2, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

    invoke-virtual {v0, v2}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->stopAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetCallback;)V

    .line 124
    iput-boolean v1, p0, Lcom/android/server/uwb/discovery/DiscoveryProvider;->mStarted:Z

    const/4 p0, 0x1

    return p0
.end method
