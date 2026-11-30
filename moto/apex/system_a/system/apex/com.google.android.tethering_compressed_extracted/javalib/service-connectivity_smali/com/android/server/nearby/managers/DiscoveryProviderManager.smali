.class public Lcom/android/server/nearby/managers/DiscoveryProviderManager;
.super Lcom/android/server/nearby/managers/ListenerMultiplexer;
.source "DiscoveryProviderManager.java"

# interfaces
.implements Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;
.implements Lcom/android/server/nearby/managers/DiscoveryManager;


# instance fields
.field private final mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

.field final mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

.field private final mContext:Landroid/content/Context;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mInjector:Lcom/android/server/nearby/injector/Injector;

.field protected final mLock:Ljava/lang/Object;

.field private final mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;


# direct methods
.method public static synthetic $r8$lambda$_1P1ZjxS5fSyLf7jn-CGZQa2m74(Landroid/nearby/NearbyDeviceParcelable;Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;
    .registers 3

    .line 123
    :try_start_0
    invoke-virtual {p1, p0}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->onNearbyDeviceDiscovered(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 125
    const-string p1, "NearbyService"

    const-string v0, "DiscoveryProviderManager failed to report callback."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public static synthetic $r8$lambda$s4I0LWyzFxIq4J8ogOm47wyEqEE(ILcom/android/server/nearby/managers/registration/DiscoveryRegistration;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;
    .registers 3

    .line 138
    :try_start_0
    invoke-virtual {p1, p0}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->reportError(I)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 140
    const-string p1, "NearbyService"

    const-string v0, "DiscoveryProviderManager failed to report error."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/nearby/injector/Injector;)V
    .registers 6

    .line 73
    invoke-direct {p0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;-><init>()V

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mLock:Ljava/lang/Object;

    .line 74
    const-string v0, "NearbyService"

    const-string v1, "DiscoveryProviderManager: "

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mContext:Landroid/content/Context;

    .line 76
    new-instance v0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-direct {v0, p1, p2}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;-><init>(Landroid/content/Context;Lcom/android/server/nearby/injector/Injector;)V

    iput-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    .line 77
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mExecutor:Ljava/util/concurrent/Executor;

    .line 78
    new-instance v1, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    new-instance v2, Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-direct {v2, p2, p1, v0}, Lcom/android/server/nearby/provider/ChreCommunication;-><init>(Lcom/android/server/nearby/injector/Injector;Landroid/content/Context;Ljava/util/concurrent/Executor;)V

    invoke-direct {v1, p1, v2, v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;-><init>(Landroid/content/Context;Lcom/android/server/nearby/provider/ChreCommunication;Ljava/util/concurrent/Executor;)V

    iput-object v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    .line 80
    iput-object p2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mInjector:Lcom/android/server/nearby/injector/Injector;

    .line 81
    new-instance p1, Lcom/android/server/nearby/NearbyConfiguration;

    invoke-direct {p1}, Lcom/android/server/nearby/NearbyConfiguration;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/util/concurrent/Executor;Lcom/android/server/nearby/injector/Injector;Lcom/android/server/nearby/provider/BleDiscoveryProvider;Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)V
    .registers 7

    .line 87
    invoke-direct {p0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;-><init>()V

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mLock:Ljava/lang/Object;

    .line 88
    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mContext:Landroid/content/Context;

    .line 89
    iput-object p2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mExecutor:Ljava/util/concurrent/Executor;

    .line 90
    iput-object p3, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mInjector:Lcom/android/server/nearby/injector/Injector;

    .line 91
    iput-object p4, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    .line 92
    iput-object p5, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    .line 93
    new-instance p1, Lcom/android/server/nearby/NearbyConfiguration;

    invoke-direct {p1}, Lcom/android/server/nearby/NearbyConfiguration;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    return-void
.end method

.method private static isChreOnly(Ljava/util/Set;)Z
    .registers 6

    .line 97
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_45

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/nearby/ScanFilter;

    .line 98
    check-cast v0, Landroid/nearby/PresenceScanFilter;

    .line 99
    invoke-virtual {v0}, Landroid/nearby/PresenceScanFilter;->getExtendedProperties()Ljava/util/List;

    move-result-object v0

    .line 100
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1b
    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/nearby/DataElement;

    .line 101
    invoke-virtual {v2}, Landroid/nearby/DataElement;->getKey()I

    move-result v3

    const/16 v4, 0x66

    if-eq v3, v4, :cond_30

    goto :goto_1b

    .line 104
    :cond_30
    invoke-virtual {v2}, Landroid/nearby/DataElement;->getValue()[B

    move-result-object v2

    if-eqz v2, :cond_4

    .line 105
    array-length v3, v2

    if-nez v3, :cond_3a

    goto :goto_4

    .line 108
    :cond_3a
    aget-byte v2, v2, v1

    invoke-static {v2}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_45
    return v1
.end method

.method private startBleProvider(Ljava/util/Set;)V
    .registers 4

    .line 253
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->isStarted()Z

    move-result v0

    if-nez v0, :cond_44

    .line 254
    const-string v0, "NearbyService"

    const-string v1, "DiscoveryProviderManager starts BLE scanning."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setListener(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;)V

    .line 256
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMerged:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    invoke-virtual {v1}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->getScanMode()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setProviderScanMode(I)V

    .line 257
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v0, v1}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setProviderScanFilters(Ljava/util/List;)V

    .line 259
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->start()V

    :cond_44
    return-void
.end method

.method private stopBleProvider()V
    .registers 1

    .line 278
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->stop()V

    return-void
.end method

.method private stopProviders()V
    .registers 1

    .line 273
    invoke-direct {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->stopBleProvider()V

    .line 274
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->stopChreProvider()V

    return-void
.end method


# virtual methods
.method public init()V
    .registers 2

    .line 150
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    invoke-virtual {v0}, Lcom/android/server/nearby/NearbyConfiguration;->enableBleInInit()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 151
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->setBleScanEnabled()Z

    .line 153
    :cond_b
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {v0}, Lcom/android/server/nearby/injector/Injector;->getContextHubManager()Landroid/hardware/location/ContextHubManager;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 154
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->init()V

    .line 156
    :cond_18
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setListener(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;)V

    return-void
.end method

.method invalidateProviderScanMode()V
    .registers 3

    .line 288
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 289
    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 290
    :try_start_f
    iget-object v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v1}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMerged:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    invoke-virtual {p0}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->getScanMode()I

    move-result p0

    invoke-interface {v1, p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setProviderScanMode(I)V

    .line 291
    monitor-exit v0

    return-void

    :catchall_22
    move-exception p0

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_f .. :try_end_24} :catchall_22

    throw p0

    .line 293
    :cond_25
    const-string p0, "NearbyService"

    const-string v0, "Skip invalidating BleDiscoveryProvider scan mode because the provider not started."

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public mergeRegistrations(Ljava/util/Collection;)Lcom/android/server/nearby/managers/MergedDiscoveryRequest;
    .registers 6

    .line 301
    new-instance p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;

    invoke-direct {p0}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;-><init>()V

    .line 303
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, -0x1

    :cond_a
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_64

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;

    .line 304
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->getActions()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->addActions(Ljava/util/Collection;)Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;

    .line 305
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->getPresenceScanFilters()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->addScanFilters(Ljava/util/Collection;)Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;

    .line 306
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mergeRegistrations: type is "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 307
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v3

    invoke-virtual {v3}, Landroid/nearby/ScanRequest;->getScanType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 306
    const-string v3, "NearbyService"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v2

    invoke-virtual {v2}, Landroid/nearby/ScanRequest;->getScanType()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->addScanType(I)Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;

    .line 309
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v2

    invoke-virtual {v2}, Landroid/nearby/ScanRequest;->isBleEnabled()Z

    move-result v2

    if-eqz v2, :cond_58

    const/4 v2, 0x1

    .line 310
    invoke-virtual {p0, v2}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->addMedium(I)Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;

    .line 312
    :cond_58
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v1

    invoke-virtual {v1}, Landroid/nearby/ScanRequest;->getScanMode()I

    move-result v1

    if-ge v0, v1, :cond_a

    move v0, v1

    goto :goto_a

    .line 317
    :cond_64
    invoke-virtual {p0, v0}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->setScanMode(I)Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;

    .line 318
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->build()Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeRegistrations(Ljava/util/Collection;)Ljava/lang/Object;
    .registers 2

    .line 58
    invoke-virtual {p0, p1}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mergeRegistrations(Ljava/util/Collection;)Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    move-result-object p0

    return-object p0
.end method

.method public onError(I)V
    .registers 5

    .line 134
    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 135
    :try_start_3
    const-string v1, "NearbyService"

    const-string v2, "Error found during scanning."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    new-instance v1, Lcom/android/server/nearby/managers/DiscoveryProviderManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/android/server/nearby/managers/DiscoveryProviderManager$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-virtual {p0, v1}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->deliverToListeners(Ljava/util/function/Function;)V

    .line 144
    monitor-exit v0

    return-void

    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p0
.end method

.method public onMergedRegistrationsUpdated()V
    .registers 1

    .line 323
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->invalidateProviderScanMode()V

    return-void
.end method

.method public onNearbyDeviceDiscovered(Landroid/nearby/NearbyDeviceParcelable;)V
    .registers 6

    .line 119
    const-string v0, "Found device"

    iget-object v1, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 120
    :try_start_5
    const-string v2, "NearbyService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    new-instance v0, Lcom/android/server/nearby/managers/DiscoveryProviderManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/server/nearby/managers/DiscoveryProviderManager$$ExternalSyntheticLambda0;-><init>(Landroid/nearby/NearbyDeviceParcelable;)V

    invoke-virtual {p0, v0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->deliverToListeners(Ljava/util/function/Function;)V

    .line 129
    monitor-exit v1

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_20

    throw p0
.end method

.method public onRegister()V
    .registers 3

    .line 175
    const-string v0, "NearbyService"

    const-string v1, "Registering the DiscoveryProviderManager."

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->startProviders()Ljava/lang/Boolean;

    return-void
.end method

.method public onUnregister()V
    .registers 3

    .line 181
    const-string v0, "NearbyService"

    const-string v1, "Unregistering the DiscoveryProviderManager."

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    invoke-direct {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->stopProviders()V

    return-void
.end method

.method public queryOffloadCapability(Landroid/nearby/aidl/IOffloadCallback;)V
    .registers 2

    .line 200
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->queryOffloadCapability(Landroid/nearby/aidl/IOffloadCallback;)V

    return-void
.end method

.method public registerScanListener(Landroid/nearby/ScanRequest;Landroid/nearby/IScanListener;Lcom/android/server/nearby/util/identity/CallerIdentity;)I
    .registers 12

    .line 165
    new-instance v0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;

    iget-object v4, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mExecutor:Ljava/util/concurrent/Executor;

    iget-object v6, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    iget-object v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mInjector:Lcom/android/server/nearby/injector/Injector;

    .line 166
    invoke-interface {v1}, Lcom/android/server/nearby/injector/Injector;->getAppOpsManager()Landroid/app/AppOpsManager;

    move-result-object v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v7}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;-><init>(Lcom/android/server/nearby/managers/ListenerMultiplexer;Landroid/nearby/ScanRequest;Landroid/nearby/IScanListener;Ljava/util/concurrent/Executor;Lcom/android/server/nearby/util/identity/CallerIdentity;Ljava/lang/Object;Landroid/app/AppOpsManager;)V

    .line 167
    iget-object p0, v1, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter p0

    .line 168
    :try_start_16
    invoke-interface {v3}, Landroid/nearby/IScanListener;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->putRegistration(Landroid/os/IBinder;Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;)V

    const/4 p1, 0x1

    .line 169
    monitor-exit p0

    return p1

    :catchall_20
    move-exception v0

    move-object p1, v0

    .line 170
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_16 .. :try_end_23} :catchall_20

    throw p1
.end method

.method public setBleScanEnabled()Z
    .registers 5

    .line 332
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {p0}, Lcom/android/server/nearby/injector/Injector;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    const/4 v0, 0x0

    .line 333
    const-string v1, "NearbyService"

    if-nez p0, :cond_11

    .line 334
    const-string p0, "BluetoothAdapter is null."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 337
    :cond_11
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_37

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->isLeEnabled()Z

    move-result v2

    if-eqz v2, :cond_1f

    goto :goto_37

    .line 340
    :cond_1f
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->isBleScanAlwaysAvailable()Z

    move-result v2

    if-nez v2, :cond_2b

    .line 341
    const-string p0, "Ble always on scan is disabled."

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 344
    :cond_2b
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->enableBLE()Z

    move-result p0

    if-nez p0, :cond_37

    .line 345
    const-string p0, "Failed to register Ble scan."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_37
    :goto_37
    return v3
.end method

.method startChreProvider(Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Landroid/nearby/ScanFilter;",
            ">;)V"
        }
    .end annotation

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DiscoveryProviderManager starts CHRE scanning. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMerged:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NearbyService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v0, v1}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setProviderScanFilters(Ljava/util/List;)V

    .line 268
    iget-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {p1}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMerged:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    invoke-virtual {v0}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->getScanMode()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setProviderScanMode(I)V

    .line 269
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->start()V

    return-void
.end method

.method startProviders()Ljava/lang/Boolean;
    .registers 8

    .line 211
    const-string v0, "startProviders: chreOnly "

    iget-object v1, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 212
    :try_start_5
    iget-object v2, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMerged:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    invoke-virtual {v2}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->getMediums()Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/nearby/com/google/common/collect/ImmutableCollection;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_26

    .line 213
    const-string p0, "NearbyService"

    const-string v0, "failed to start any provider because client disabled BLE"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    monitor-exit v1

    return-object p0

    :catchall_23
    move-exception p0

    goto/16 :goto_a1

    .line 216
    :cond_26
    iget-object v2, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMerged:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    invoke-virtual {v2}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->getScanFilters()Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object v2

    .line 217
    invoke-static {v2}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->isChreOnly(Ljava/util/Set;)Z

    move-result v3

    .line 218
    iget-object v4, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {v4}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->available()Ljava/lang/Boolean;

    move-result-object v4

    .line 219
    const-string v5, "NearbyService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " chreAvailable "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v4, :cond_66

    if-eqz v3, :cond_5f

    .line 222
    const-string p0, "NearbyService"

    const-string v0, "client wants CHRE only and Nearby service is still querying CHRE status"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 224
    monitor-exit v1

    return-object p0

    .line 226
    :cond_5f
    invoke-direct {p0, v2}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->startBleProvider(Ljava/util/Set;)V

    .line 227
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    monitor-exit v1

    return-object p0

    .line 230
    :cond_66
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_80

    if-eqz v3, :cond_79

    .line 232
    const-string p0, "NearbyService"

    const-string v0, "failed to start any provider because client wants CHRE only and CHRE is not available"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    monitor-exit v1

    return-object p0

    .line 237
    :cond_79
    invoke-direct {p0, v2}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->startBleProvider(Ljava/util/Set;)V

    .line 238
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    monitor-exit v1

    return-object p0

    .line 241
    :cond_80
    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMerged:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    invoke-virtual {v0}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->getScanTypes()Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object v0

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/server/nearby/com/google/common/collect/ImmutableCollection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9a

    .line 242
    invoke-virtual {p0, v2}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->startChreProvider(Ljava/util/Collection;)V

    .line 243
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    monitor-exit v1

    return-object p0

    .line 246
    :cond_9a
    invoke-direct {p0, v2}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->startBleProvider(Ljava/util/Set;)V

    .line 247
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    monitor-exit v1

    return-object p0

    .line 248
    :goto_a1
    monitor-exit v1
    :try_end_a2
    .catchall {:try_start_5 .. :try_end_a2} :catchall_23

    throw p0
.end method

.method protected stopChreProvider()V
    .registers 1

    .line 283
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->stop()V

    return-void
.end method

.method public unregisterScanListener(Landroid/nearby/IScanListener;)V
    .registers 4

    .line 189
    const-string v0, "NearbyService"

    const-string v1, "Unregister scan listener"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 191
    :try_start_a
    invoke-interface {p1}, Landroid/nearby/IScanListener;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->removeRegistration(Landroid/os/IBinder;)V

    .line 192
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_13

    throw p0
.end method
