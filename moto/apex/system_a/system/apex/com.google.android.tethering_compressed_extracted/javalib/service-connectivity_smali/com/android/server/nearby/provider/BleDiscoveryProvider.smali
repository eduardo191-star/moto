.class public Lcom/android/server/nearby/provider/BleDiscoveryProvider;
.super Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;
.source "BleDiscoveryProvider.java"


# static fields
.field private static final NEARBY_EXECUTOR:Ljava/util/concurrent/Executor;


# instance fields
.field private final mInjector:Lcom/android/server/nearby/injector/Injector;

.field private final mLock:Ljava/lang/Object;

.field private mScanCallback:Landroid/bluetooth/le/ScanCallback;

.field private mScanFilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/nearby/ScanFilter;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$msetPresenceDevice(Lcom/android/server/nearby/provider/BleDiscoveryProvider;[BLandroid/nearby/NearbyDeviceParcelable$Builder;Ljava/lang/String;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->setPresenceDevice([BLandroid/nearby/NearbyDeviceParcelable$Builder;Ljava/lang/String;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 63
    invoke-static {}, Lcom/android/server/nearby/util/ForegroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    sput-object v0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->NEARBY_EXECUTOR:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/nearby/injector/Injector;)V
    .registers 4

    .line 109
    sget-object v0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->NEARBY_EXECUTOR:Ljava/util/concurrent/Executor;

    invoke-direct {p0, p1, v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;-><init>(Landroid/content/Context;Ljava/util/concurrent/Executor;)V

    .line 65
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mLock:Ljava/lang/Object;

    .line 71
    new-instance p1, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;

    invoke-direct {p1, p0}, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;-><init>(Lcom/android/server/nearby/provider/BleDiscoveryProvider;)V

    iput-object p1, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mScanCallback:Landroid/bluetooth/le/ScanCallback;

    .line 110
    iput-object p2, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mInjector:Lcom/android/server/nearby/injector/Injector;

    return-void
.end method

.method private getBleScanner()Landroid/bluetooth/le/BluetoothLeScanner;
    .registers 1

    .line 152
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {p0}, Lcom/android/server/nearby/injector/Injector;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    if-nez p0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 156
    :cond_a
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object p0

    return-object p0
.end method

.method private static getPresenceDevice(Lcom/android/server/nearby/presence/ExtendedAdvertisement;Ljava/lang/String;I)Landroid/nearby/PresenceDevice;
    .registers 8

    const/4 v0, 0x0

    .line 116
    new-array v0, v0, [B

    .line 117
    new-instance v1, Landroid/nearby/PresenceDevice$Builder;

    .line 119
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 120
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getSalt()[B

    move-result-object v3

    .line 122
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getIdentity()[B

    move-result-object v4

    invoke-direct {v1, v2, v3, v0, v4}, Landroid/nearby/PresenceDevice$Builder;-><init>(Ljava/lang/String;[B[B[B)V

    const/4 v0, 0x1

    .line 123
    invoke-virtual {v1, v0}, Landroid/nearby/PresenceDevice$Builder;->addMedium(I)Landroid/nearby/PresenceDevice$Builder;

    move-result-object v0

    .line 124
    invoke-virtual {v0, p1}, Landroid/nearby/PresenceDevice$Builder;->setName(Ljava/lang/String;)Landroid/nearby/PresenceDevice$Builder;

    move-result-object p1

    .line 125
    invoke-virtual {p1, p2}, Landroid/nearby/PresenceDevice$Builder;->setRssi(I)Landroid/nearby/PresenceDevice$Builder;

    move-result-object p1

    .line 126
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->getDataElements()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/nearby/DataElement;

    .line 127
    invoke-virtual {p1, p2}, Landroid/nearby/PresenceDevice$Builder;->addExtendedProperty(Landroid/nearby/DataElement;)Landroid/nearby/PresenceDevice$Builder;

    goto :goto_2d

    .line 129
    :cond_3d
    invoke-virtual {p1}, Landroid/nearby/PresenceDevice$Builder;->build()Landroid/nearby/PresenceDevice;

    move-result-object p0

    return-object p0
.end method

.method private static getScanFilters()Ljava/util/List;
    .registers 6

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 134
    new-instance v1, Landroid/bluetooth/le/ScanFilter$Builder;

    invoke-direct {v1}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    sget-object v2, Lcom/android/server/nearby/presence/PresenceConstants;->PRESENCE_UUID:Landroid/os/ParcelUuid;

    const/4 v3, 0x1

    new-array v4, v3, [B

    const/4 v5, 0x0

    aput-byte v5, v4, v5

    new-array v3, v3, [B

    aput-byte v5, v3, v5

    .line 136
    invoke-virtual {v1, v2, v4, v3}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceData(Landroid/os/ParcelUuid;[B[B)Landroid/bluetooth/le/ScanFilter$Builder;

    move-result-object v1

    .line 137
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    move-result-object v1

    .line 134
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private getScanSettings(Z)Landroid/bluetooth/le/ScanSettings;
    .registers 4

    .line 232
    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mController:Lcom/android/server/nearby/provider/DiscoveryProviderController;

    invoke-interface {p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->getProviderScanMode()I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_14

    const/4 v0, 0x0

    if-eqz p0, :cond_14

    const/4 v1, 0x1

    if-eq p0, v1, :cond_13

    const/4 v1, 0x2

    if-eq p0, v1, :cond_13

    goto :goto_14

    :cond_13
    move v0, v1

    .line 246
    :cond_14
    :goto_14
    new-instance p0, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {p0}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    invoke-virtual {p0, v0}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/bluetooth/le/ScanSettings$Builder;->setLegacy(Z)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object p0

    return-object p0
.end method

.method private isBleAvailable()Z
    .registers 2

    .line 142
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {p0}, Lcom/android/server/nearby/injector/Injector;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_a

    return v0

    .line 147
    :cond_a
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    return v0
.end method

.method private setPresenceDevice([BLandroid/nearby/NearbyDeviceParcelable$Builder;Ljava/lang/String;I)V
    .registers 9

    .line 256
    iget-object v0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 257
    :try_start_3
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mScanFilters:Ljava/util/List;

    if-nez p0, :cond_b

    .line 258
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_64

    .line 260
    :cond_b
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/nearby/ScanFilter;

    .line 261
    instance-of v2, v1, Landroid/nearby/PresenceScanFilter;

    if-eqz v2, :cond_f

    .line 264
    check-cast v1, Landroid/nearby/PresenceScanFilter;

    .line 265
    invoke-virtual {v1}, Landroid/nearby/PresenceScanFilter;->getCredentials()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_29
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/nearby/PublicCredential;

    .line 267
    invoke-static {p1, v2}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->fromBytes([BLandroid/nearby/PublicCredential;)Lcom/android/server/nearby/presence/ExtendedAdvertisement;

    move-result-object v3

    if-nez v3, :cond_3c

    goto :goto_29

    .line 271
    :cond_3c
    invoke-static {v3, p3, p4}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->getPresenceDevice(Lcom/android/server/nearby/presence/ExtendedAdvertisement;Ljava/lang/String;I)Landroid/nearby/PresenceDevice;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setPresenceDevice(Landroid/nearby/PresenceDevice;)Landroid/nearby/NearbyDeviceParcelable$Builder;

    .line 273
    invoke-virtual {v2}, Landroid/nearby/PublicCredential;->getEncryptedMetadataKeyTag()[B

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setEncryptionKeyTag([B)Landroid/nearby/NearbyDeviceParcelable$Builder;

    .line 274
    invoke-virtual {v2}, Landroid/nearby/PublicCredential;->getSecretId()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/nearby/util/ArrayUtils;->isEmpty([B)Z

    move-result p0

    if-nez p0, :cond_60

    .line 275
    invoke-virtual {v2}, Landroid/nearby/PublicCredential;->getSecretId()[B

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    int-to-long p0, p0

    invoke-virtual {p2, p0, p1}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setDeviceId(J)Landroid/nearby/NearbyDeviceParcelable$Builder;

    .line 277
    :cond_60
    monitor-exit v0

    return-void

    .line 281
    :cond_62
    monitor-exit v0

    return-void

    :goto_64
    monitor-exit v0
    :try_end_65
    .catchall {:try_start_3 .. :try_end_65} :catchall_9

    throw p0
.end method

.method private startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V
    .registers 5

    .line 211
    const-string v0, "NearbyService"

    :try_start_2
    invoke-direct {p0}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->getBleScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object p0

    if-nez p0, :cond_10

    .line 213
    const-string p0, "BleDiscoveryProvider failed to start BLE scanning because BluetoothLeScanner is null."

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catch_e
    move-exception p0

    goto :goto_14

    .line 217
    :cond_10
    invoke-virtual {p0, p1, p2, p3}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V
    :try_end_13
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_13} :catch_e
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_13} :catch_e
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_13} :catch_e

    return-void

    .line 226
    :goto_14
    const-string p1, "BleDiscoveryProvider failed to start BLE scanning."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method protected getFiltersLocked()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/nearby/ScanFilter;",
            ">;"
        }
    .end annotation

    .line 202
    iget-object v0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 203
    :try_start_3
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mScanFilters:Ljava/util/List;

    if-nez p0, :cond_9

    const/4 p0, 0x0

    goto :goto_d

    :cond_9
    invoke-static {p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1$$ExternalSyntheticBackport0;->m(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    :goto_d
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    .line 204
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method getScanCallback()Landroid/bluetooth/le/ScanCallback;
    .registers 1

    .line 251
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mScanCallback:Landroid/bluetooth/le/ScanCallback;

    return-object p0
.end method

.method protected invalidateScanMode()V
    .registers 1

    .line 189
    invoke-virtual {p0}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->onStop()V

    .line 190
    invoke-virtual {p0}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->onStart()V

    return-void
.end method

.method protected onSetScanFilters(Ljava/util/List;)V
    .registers 3

    .line 195
    iget-object v0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-nez p1, :cond_7

    const/4 p1, 0x0

    goto :goto_b

    .line 196
    :cond_7
    :try_start_7
    invoke-static {p1}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1$$ExternalSyntheticBackport0;->m(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    :goto_b
    iput-object p1, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mScanFilters:Ljava/util/List;

    .line 197
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_f

    throw p0
.end method

.method protected onStart()V
    .registers 4

    .line 161
    invoke-direct {p0}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->isBleAvailable()Z

    move-result v0

    const-string v1, "NearbyService"

    if-eqz v0, :cond_1c

    .line 162
    const-string v0, "BleDiscoveryProvider started"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    invoke-static {}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->getScanFilters()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->getScanSettings(Z)Landroid/bluetooth/le/ScanSettings;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mScanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    return-void

    .line 166
    :cond_1c
    const-string v0, "Cannot start BleDiscoveryProvider because Ble is not available."

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mController:Lcom/android/server/nearby/provider/DiscoveryProviderController;

    invoke-interface {p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->stop()V

    return-void
.end method

.method protected onStop()V
    .registers 4

    .line 172
    invoke-direct {p0}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->getBleScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    if-nez v0, :cond_e

    .line 174
    const-string p0, "NearbyService"

    const-string v0, "BleDiscoveryProvider failed to stop BLE scanning because BluetoothLeScanner is null."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 178
    :cond_e
    const-string v1, "NearbyService"

    const-string v2, "Ble scan stopped."

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget-object v1, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mScanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    .line 180
    iget-object v0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 181
    :try_start_1d
    iget-object v1, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mScanFilters:Ljava/util/List;

    if-eqz v1, :cond_27

    const/4 v1, 0x0

    .line 182
    iput-object v1, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->mScanFilters:Ljava/util/List;

    goto :goto_27

    :catchall_25
    move-exception p0

    goto :goto_29

    .line 184
    :cond_27
    :goto_27
    monitor-exit v0

    return-void

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_1d .. :try_end_2a} :catchall_25

    throw p0
.end method
