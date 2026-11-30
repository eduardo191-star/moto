.class public Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;
.super Ljava/lang/Object;
.source "DiscoveryProviderManagerLegacy.java"

# interfaces
.implements Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;
.implements Lcom/android/server/nearby/managers/DiscoveryManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;,
        Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;
    }
.end annotation


# instance fields
.field private final mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

.field final mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

.field private final mContext:Landroid/content/Context;

.field private final mInjector:Lcom/android/server/nearby/injector/Injector;

.field protected final mLock:Ljava/lang/Object;

.field private final mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

.field private mScanMode:I

.field private final mScanTypeScanListenerRecordMap:Ljava/util/Map;


# direct methods
.method public static synthetic $r8$lambda$Wx4hzyTjeDmDv5uSefH1XAerGHo(Landroid/nearby/ScanFilter;)Z
    .registers 2

    .line 171
    invoke-virtual {p0}, Landroid/nearby/ScanFilter;->getType()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$w4ophSIZFwjeou5qkxpLPhOOChw(Landroid/nearby/ScanFilter;)Z
    .registers 2

    .line 414
    invoke-virtual {p0}, Landroid/nearby/ScanFilter;->getType()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/nearby/injector/Injector;)V
    .registers 6

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mLock:Ljava/lang/Object;

    .line 81
    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mContext:Landroid/content/Context;

    .line 82
    new-instance v0, Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-direct {v0, p1, p2}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;-><init>(Landroid/content/Context;Lcom/android/server/nearby/injector/Injector;)V

    iput-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    .line 83
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 84
    new-instance v1, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    new-instance v2, Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-direct {v2, p2, p1, v0}, Lcom/android/server/nearby/provider/ChreCommunication;-><init>(Lcom/android/server/nearby/injector/Injector;Landroid/content/Context;Ljava/util/concurrent/Executor;)V

    invoke-direct {v1, p1, v2, v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;-><init>(Landroid/content/Context;Lcom/android/server/nearby/provider/ChreCommunication;Ljava/util/concurrent/Executor;)V

    iput-object v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    .line 87
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    .line 88
    iput-object p2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mInjector:Lcom/android/server/nearby/injector/Injector;

    .line 89
    new-instance p1, Lcom/android/server/nearby/NearbyConfiguration;

    invoke-direct {p1}, Lcom/android/server/nearby/NearbyConfiguration;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    .line 90
    const-string p0, "NearbyService"

    const-string p1, "DiscoveryProviderManagerLegacy: "

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/nearby/injector/Injector;Lcom/android/server/nearby/provider/BleDiscoveryProvider;Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/server/nearby/injector/Injector;",
            "Lcom/android/server/nearby/provider/BleDiscoveryProvider;",
            "Lcom/android/server/nearby/provider/ChreDiscoveryProvider;",
            "Ljava/util/Map<",
            "Landroid/os/IBinder;",
            "Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;",
            ">;)V"
        }
    .end annotation

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mLock:Ljava/lang/Object;

    .line 98
    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mContext:Landroid/content/Context;

    .line 99
    iput-object p2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mInjector:Lcom/android/server/nearby/injector/Injector;

    .line 100
    iput-object p3, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    .line 101
    iput-object p4, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    .line 102
    iput-object p5, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    .line 103
    new-instance p1, Lcom/android/server/nearby/NearbyConfiguration;

    invoke-direct {p1}, Lcom/android/server/nearby/NearbyConfiguration;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    return-void
.end method

.method private getPresenceScanFilters()Ljava/util/List;
    .registers 6

    .line 406
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 407
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 408
    iget-object v2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder;

    .line 409
    iget-object v4, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;

    .line 411
    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v3

    invoke-virtual {v3}, Landroid/nearby/ScanRequest;->getScanFilters()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$$ExternalSyntheticLambda0;-><init>()V

    .line 412
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 415
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 416
    invoke-interface {v1, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_12

    :catchall_49
    move-exception p0

    goto :goto_4d

    .line 418
    :cond_4b
    monitor-exit v0

    return-object v1

    .line 419
    :goto_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_3 .. :try_end_4e} :catchall_49

    throw p0
.end method

.method private static isChreOnly(Ljava/util/List;)Z
    .registers 6

    .line 107
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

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

    .line 108
    check-cast v0, Landroid/nearby/PresenceScanFilter;

    .line 109
    invoke-virtual {v0}, Landroid/nearby/PresenceScanFilter;->getExtendedProperties()Ljava/util/List;

    move-result-object v0

    .line 110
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

    .line 111
    invoke-virtual {v2}, Landroid/nearby/DataElement;->getKey()I

    move-result v3

    const/16 v4, 0x66

    if-eq v3, v4, :cond_30

    goto :goto_1b

    .line 114
    :cond_30
    invoke-virtual {v2}, Landroid/nearby/DataElement;->getValue()[B

    move-result-object v2

    if-eqz v2, :cond_4

    .line 115
    array-length v3, v2

    if-nez v3, :cond_3a

    goto :goto_4

    .line 118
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

.method static presenceFilterMatches(Landroid/nearby/NearbyDeviceParcelable;Ljava/util/List;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/nearby/NearbyDeviceParcelable;",
            "Ljava/util/List<",
            "Landroid/nearby/ScanFilter;",
            ">;)Z"
        }
    .end annotation

    .line 130
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 133
    :cond_8
    invoke-static {p0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->fromDevice(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult;

    move-result-object p0

    .line 134
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/nearby/ScanFilter;

    .line 135
    check-cast v0, Landroid/nearby/PresenceScanFilter;

    .line 136
    invoke-virtual {p0, v0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->matches(Landroid/nearby/PresenceScanFilter;)Z

    move-result v0

    if-eqz v0, :cond_10

    return v1

    :cond_25
    const/4 p0, 0x0

    return p0
.end method

.method private startBleProvider(Ljava/util/List;)V
    .registers 4

    .line 388
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->isStarted()Z

    move-result v0

    if-nez v0, :cond_39

    .line 389
    const-string v0, "NearbyService"

    const-string v1, "DiscoveryProviderManagerLegacy starts BLE scanning."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setListener(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;)V

    .line 391
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    iget v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanMode:I

    invoke-interface {v0, v1}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setProviderScanMode(I)V

    .line 392
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setProviderScanFilters(Ljava/util/List;)V

    .line 393
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->start()V

    :cond_39
    return-void
.end method

.method private stopBleProvider()V
    .registers 1

    .line 428
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->stop()V

    return-void
.end method

.method private stopProviders()V
    .registers 1

    .line 423
    invoke-direct {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->stopBleProvider()V

    .line 424
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->stopChreProvider()V

    return-void
.end method


# virtual methods
.method public init()V
    .registers 2

    .line 229
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    invoke-virtual {v0}, Lcom/android/server/nearby/NearbyConfiguration;->enableBleInInit()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 230
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->setBleScanEnabled()Z

    .line 232
    :cond_b
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {v0}, Lcom/android/server/nearby/injector/Injector;->getContextHubManager()Landroid/hardware/location/ContextHubManager;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 233
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->init()V

    .line 235
    :cond_18
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setListener(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;)V

    return-void
.end method

.method invalidateProviderScanMode()V
    .registers 2

    .line 438
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 439
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mBleDiscoveryProvider:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    iget p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanMode:I

    invoke-interface {v0, p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setProviderScanMode(I)V

    return-void

    .line 441
    :cond_18
    const-string p0, "NearbyService"

    const-string v0, "Skip invalidating BleDiscoveryProvider scan mode because the provider not started."

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onError(I)V
    .registers 8

    .line 196
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 197
    :try_start_3
    iget-object v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {v1}, Lcom/android/server/nearby/injector/Injector;->getAppOpsManager()Landroid/app/AppOpsManager;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Landroid/app/AppOpsManager;

    .line 198
    iget-object v2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder;

    .line 199
    iget-object v4, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;

    if-nez v3, :cond_39

    .line 201
    const-string v3, "NearbyService"

    const-string v4, "DiscoveryProviderManagerLegacy cannot find the scan record."

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19

    :catchall_37
    move-exception p0

    goto :goto_70

    .line 204
    :cond_39
    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getCallerIdentity()Lcom/android/server/nearby/util/identity/CallerIdentity;

    move-result-object v4

    .line 205
    invoke-static {v1, v4}, Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;->noteDiscoveryResultDelivery(Landroid/app/AppOpsManager;Lcom/android/server/nearby/util/identity/CallerIdentity;)Z

    move-result v4

    if-nez v4, :cond_5d

    .line 207
    const-string p0, "NearbyService"

    const-string p1, "[DiscoveryProviderManagerLegacy] scan permission revoked - not forwarding results"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4a
    .catchall {:try_start_3 .. :try_end_4a} :catchall_37

    .line 210
    :try_start_4a
    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanListener()Landroid/nearby/IScanListener;

    move-result-object p0

    const/4 p1, 0x3

    invoke-interface {p0, p1}, Landroid/nearby/IScanListener;->onError(I)V
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_4a .. :try_end_52} :catch_53
    .catchall {:try_start_4a .. :try_end_52} :catchall_37

    goto :goto_5b

    :catch_53
    move-exception p0

    .line 212
    :try_start_54
    const-string p1, "NearbyService"

    const-string v1, "DiscoveryProviderManagerLegacy failed to report error."

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 214
    :goto_5b
    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_54 .. :try_end_5c} :catchall_37

    goto :goto_6f

    .line 218
    :cond_5d
    :try_start_5d
    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanListener()Landroid/nearby/IScanListener;

    move-result-object v3

    invoke-interface {v3, p1}, Landroid/nearby/IScanListener;->onError(I)V
    :try_end_64
    .catch Landroid/os/RemoteException; {:try_start_5d .. :try_end_64} :catch_65
    .catchall {:try_start_5d .. :try_end_64} :catchall_37

    goto :goto_19

    :catch_65
    move-exception v3

    .line 220
    :try_start_66
    const-string v4, "NearbyService"

    const-string v5, "DiscoveryProviderManagerLegacy failed to report onError."

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_19

    .line 223
    :cond_6e
    monitor-exit v0

    :goto_6f
    return-void

    :goto_70
    monitor-exit v0
    :try_end_71
    .catchall {:try_start_66 .. :try_end_71} :catchall_37

    throw p0
.end method

.method public onNearbyDeviceDiscovered(Landroid/nearby/NearbyDeviceParcelable;)V
    .registers 8

    .line 145
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 146
    :try_start_3
    iget-object v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {v1}, Lcom/android/server/nearby/injector/Injector;->getAppOpsManager()Landroid/app/AppOpsManager;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Landroid/app/AppOpsManager;

    .line 147
    iget-object v2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_bc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder;

    .line 148
    iget-object v4, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;

    if-nez v3, :cond_3a

    .line 150
    const-string v3, "NearbyService"

    const-string v4, "DiscoveryProviderManagerLegacy cannot find the scan record."

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19

    :catchall_37
    move-exception p0

    goto/16 :goto_be

    .line 153
    :cond_3a
    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getCallerIdentity()Lcom/android/server/nearby/util/identity/CallerIdentity;

    move-result-object v4

    .line 154
    invoke-static {v1, v4}, Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;->noteDiscoveryResultDelivery(Landroid/app/AppOpsManager;Lcom/android/server/nearby/util/identity/CallerIdentity;)Z

    move-result v4

    if-nez v4, :cond_5e

    .line 156
    const-string p0, "NearbyService"

    const-string p1, "[DiscoveryProviderManagerLegacy] scan permission revoked - not forwarding results"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4b
    .catchall {:try_start_3 .. :try_end_4b} :catchall_37

    .line 159
    :try_start_4b
    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanListener()Landroid/nearby/IScanListener;

    move-result-object p0

    const/4 p1, 0x3

    invoke-interface {p0, p1}, Landroid/nearby/IScanListener;->onError(I)V
    :try_end_53
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_53} :catch_54
    .catchall {:try_start_4b .. :try_end_53} :catchall_37

    goto :goto_5c

    :catch_54
    move-exception p0

    .line 161
    :try_start_55
    const-string p1, "NearbyService"

    const-string v1, "DiscoveryProviderManagerLegacy failed to report error."

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 163
    :goto_5c
    monitor-exit v0

    goto :goto_bd

    .line 166
    :cond_5e
    invoke-virtual {p1}, Landroid/nearby/NearbyDeviceParcelable;->getScanType()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_92

    .line 168
    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v4

    invoke-virtual {v4}, Landroid/nearby/ScanRequest;->getScanFilters()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$$ExternalSyntheticLambda1;-><init>()V

    .line 169
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 173
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 174
    invoke-static {p1, v4}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->presenceFilterMatches(Landroid/nearby/NearbyDeviceParcelable;Ljava/util/List;)Z

    move-result v4

    if-nez v4, :cond_92

    .line 175
    const-string v3, "NearbyService"

    const-string v4, "presence filter does not match for the scanned Presence Device"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_91
    .catchall {:try_start_55 .. :try_end_91} :catchall_37

    goto :goto_19

    .line 181
    :cond_92
    :try_start_92
    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanListener()Landroid/nearby/IScanListener;

    move-result-object v4

    .line 184
    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v5

    invoke-virtual {v5}, Landroid/nearby/ScanRequest;->getScanType()I

    move-result v5

    .line 183
    invoke-static {v5, p1}, Lcom/android/server/nearby/provider/PrivacyFilter;->filter(ILandroid/nearby/NearbyDeviceParcelable;)Landroid/nearby/NearbyDeviceParcelable;

    move-result-object v5

    .line 182
    invoke-interface {v4, v5}, Landroid/nearby/IScanListener;->onDiscovered(Landroid/nearby/NearbyDeviceParcelable;)V

    .line 186
    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->hashCode()I

    move-result v4

    invoke-virtual {v3}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v3

    .line 185
    invoke-static {v4, v3, p1}, Lcom/android/server/nearby/metrics/NearbyMetrics;->logScanDeviceDiscovered(ILandroid/nearby/ScanRequest;Landroid/nearby/NearbyDeviceParcelable;)V
    :try_end_b0
    .catch Landroid/os/RemoteException; {:try_start_92 .. :try_end_b0} :catch_b2
    .catchall {:try_start_92 .. :try_end_b0} :catchall_37

    goto/16 :goto_19

    :catch_b2
    move-exception v3

    .line 188
    :try_start_b3
    const-string v4, "NearbyService"

    const-string v5, "DiscoveryProviderManagerLegacy failed to report onDiscovered."

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_19

    .line 191
    :cond_bc
    monitor-exit v0

    :goto_bd
    return-void

    :goto_be
    monitor-exit v0
    :try_end_bf
    .catchall {:try_start_b3 .. :try_end_bf} :catchall_37

    throw p0
.end method

.method public queryOffloadCapability(Landroid/nearby/aidl/IOffloadCallback;)V
    .registers 2

    .line 340
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->queryOffloadCapability(Landroid/nearby/aidl/IOffloadCallback;)V

    return-void
.end method

.method public registerScanListener(Landroid/nearby/ScanRequest;Landroid/nearby/IScanListener;Lcom/android/server/nearby/util/identity/CallerIdentity;)I
    .registers 11

    .line 244
    const-string v0, "Already registered the scanRequest: "

    iget-object v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mLock:Ljava/lang/Object;

    monitor-enter v1

    if-eqz p2, :cond_10

    .line 246
    :try_start_7
    new-instance v2, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;

    invoke-direct {v2, p0, p2}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;-><init>(Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;Landroid/nearby/IScanListener;)V

    goto :goto_11

    :catchall_d
    move-exception p0

    goto/16 :goto_97

    :cond_10
    const/4 v2, 0x0

    .line 247
    :goto_11
    invoke-interface {p2}, Landroid/nearby/IScanListener;->asBinder()Landroid/os/IBinder;

    move-result-object v3
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_d

    const/4 v4, 0x0

    if-eqz v3, :cond_26

    if-eqz v2, :cond_26

    .line 250
    :try_start_1a
    invoke-interface {v3, v2, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1d} :catch_1e
    .catchall {:try_start_1a .. :try_end_1d} :catchall_d

    goto :goto_26

    .line 252
    :catch_1e
    :try_start_1e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can\'t link to scan listener\'s death"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 255
    :cond_26
    :goto_26
    iget-object v5, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {p2}, Landroid/nearby/IScanListener;->asBinder()Landroid/os/IBinder;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_58

    .line 256
    iget-object v5, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    .line 257
    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;

    invoke-virtual {v5}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v5

    .line 258
    invoke-virtual {p1, v5}, Landroid/nearby/ScanRequest;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_58

    .line 259
    const-string p0, "NearbyService"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    monitor-exit v1

    return v6

    .line 263
    :cond_58
    new-instance v0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;

    invoke-direct {v0, p1, p2, p3, v2}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;-><init>(Landroid/nearby/ScanRequest;Landroid/nearby/IScanListener;Lcom/android/server/nearby/util/identity/CallerIdentity;Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;)V

    .line 266
    iget-object p2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {p2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    invoke-virtual {p0, p1}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->startProviders(Landroid/nearby/ScanRequest;)Ljava/lang/Boolean;

    move-result-object p2

    if-nez p2, :cond_6f

    .line 269
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {p0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    monitor-exit v1

    return v4

    .line 272
    :cond_6f
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_7d

    .line 273
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {p0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x2

    .line 274
    monitor-exit v1

    return p0

    .line 276
    :cond_7d
    invoke-virtual {v0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->hashCode()I

    move-result p2

    invoke-static {p2, p1}, Lcom/android/server/nearby/metrics/NearbyMetrics;->logScanStarted(ILandroid/nearby/ScanRequest;)V

    .line 277
    iget p2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanMode:I

    invoke-virtual {p1}, Landroid/nearby/ScanRequest;->getScanMode()I

    move-result p3

    if-ge p2, p3, :cond_95

    .line 278
    invoke-virtual {p1}, Landroid/nearby/ScanRequest;->getScanMode()I

    move-result p1

    iput p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanMode:I

    .line 279
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->invalidateProviderScanMode()V

    .line 281
    :cond_95
    monitor-exit v1

    return v6

    .line 282
    :goto_97
    monitor-exit v1
    :try_end_98
    .catchall {:try_start_1e .. :try_end_98} :catchall_d

    throw p0
.end method

.method public setBleScanEnabled()Z
    .registers 5

    .line 522
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {p0}, Lcom/android/server/nearby/injector/Injector;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    const/4 v0, 0x0

    .line 523
    const-string v1, "NearbyService"

    if-nez p0, :cond_11

    .line 524
    const-string p0, "BluetoothAdapter is null."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 527
    :cond_11
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_37

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->isLeEnabled()Z

    move-result v2

    if-eqz v2, :cond_1f

    goto :goto_37

    .line 530
    :cond_1f
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->isBleScanAlwaysAvailable()Z

    move-result v2

    if-nez v2, :cond_2b

    .line 531
    const-string p0, "Ble always on scan is disabled."

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 534
    :cond_2b
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->enableBLE()Z

    move-result p0

    if-nez p0, :cond_37

    .line 535
    const-string p0, "Failed to register Ble scan."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_37
    :goto_37
    return v3
.end method

.method startChreProvider(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/nearby/ScanFilter;",
            ">;)V"
        }
    .end annotation

    .line 399
    const-string v0, "NearbyService"

    const-string v1, "DiscoveryProviderManagerLegacy starts CHRE scanning."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setProviderScanFilters(Ljava/util/List;)V

    .line 401
    iget-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {p1}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object p1

    iget v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanMode:I

    invoke-interface {p1, v0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->setProviderScanMode(I)V

    .line 402
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->start()V

    return-void
.end method

.method startProviders(Landroid/nearby/ScanRequest;)Ljava/lang/Boolean;
    .registers 6

    .line 351
    invoke-virtual {p1}, Landroid/nearby/ScanRequest;->isBleEnabled()Z

    move-result v0

    const-string v1, "NearbyService"

    if-nez v0, :cond_10

    .line 352
    const-string p0, "failed to start any provider because client disabled BLE"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 355
    :cond_10
    invoke-direct {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->getPresenceScanFilters()Ljava/util/List;

    move-result-object v0

    .line 356
    invoke-static {v0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->isChreOnly(Ljava/util/List;)Z

    move-result v2

    .line 357
    iget-object v3, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {v3}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->available()Ljava/lang/Boolean;

    move-result-object v3

    if-nez v3, :cond_2f

    if-eqz v2, :cond_29

    .line 360
    const-string p0, "client wants CHRE only and Nearby service is still querying CHRE status"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 364
    :cond_29
    invoke-direct {p0, v0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->startBleProvider(Ljava/util/List;)V

    .line 365
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 368
    :cond_2f
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_45

    if-eqz v2, :cond_3f

    .line 370
    const-string p0, "failed to start any provider because client wants CHRE only and CHRE is not available"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 374
    :cond_3f
    invoke-direct {p0, v0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->startBleProvider(Ljava/util/List;)V

    .line 375
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 378
    :cond_45
    invoke-virtual {p1}, Landroid/nearby/ScanRequest;->getScanType()I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_52

    .line 379
    invoke-virtual {p0, v0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->startChreProvider(Ljava/util/List;)V

    .line 380
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 383
    :cond_52
    invoke-direct {p0, v0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->startBleProvider(Ljava/util/List;)V

    .line 384
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0
.end method

.method protected stopChreProvider()V
    .registers 1

    .line 433
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mChreDiscoveryProvider:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-virtual {p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/nearby/provider/DiscoveryProviderController;->stop()V

    return-void
.end method

.method public unregisterScanListener(Landroid/nearby/IScanListener;)V
    .registers 6

    .line 289
    invoke-interface {p1}, Landroid/nearby/IScanListener;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 290
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 291
    :try_start_7
    iget-object v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    .line 292
    const-string p0, "NearbyService"

    const-string p1, "Cannot unregister the scanRequest because the request is never registered."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    monitor-exit v0

    return-void

    :catchall_18
    move-exception p0

    goto/16 :goto_9a

    .line 299
    :cond_1b
    iget-object v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    .line 300
    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;

    .line 301
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getDeathRecipient()Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;

    move-result-object v2

    if-eqz p1, :cond_33

    if-eqz v2, :cond_33

    .line 303
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getDeathRecipient()Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {p1, v2, v3}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 305
    :cond_33
    const-string p1, "NearbyService"

    const-string v2, "DiscoveryProviderManagerLegacy unregistered scan listener."

    invoke-static {p1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->hashCode()I

    move-result p1

    invoke-virtual {v1}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/android/server/nearby/metrics/NearbyMetrics;->logScanStopped(ILandroid/nearby/ScanRequest;)V

    .line 307
    iget-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_59

    .line 308
    const-string p1, "NearbyService"

    const-string v1, "DiscoveryProviderManagerLegacy stops provider because there is no scan listener registered."

    invoke-static {p1, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    invoke-direct {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->stopProviders()V

    .line 311
    monitor-exit v0

    return-void

    .line 317
    :cond_59
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object p1

    invoke-virtual {p1}, Landroid/nearby/ScanRequest;->getScanMode()I

    move-result p1

    iget v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanMode:I

    if-ne p1, v1, :cond_98

    .line 318
    const-string p1, "NearbyService"

    const-string v1, "DiscoveryProviderManagerLegacy starts to find the new highest scan mode because the highest scan mode listener was unregistered."

    invoke-static {p1, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    iget-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanTypeScanListenerRecordMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, -0x1

    :cond_77
    :goto_77
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;

    .line 323
    invoke-virtual {v2}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->getScanRequest()Landroid/nearby/ScanRequest;

    move-result-object v2

    invoke-virtual {v2}, Landroid/nearby/ScanRequest;->getScanMode()I

    move-result v2

    if-le v2, v1, :cond_77

    move v1, v2

    goto :goto_77

    .line 328
    :cond_8f
    iget p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanMode:I

    if-eq p1, v1, :cond_98

    .line 329
    iput v1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->mScanMode:I

    .line 330
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->invalidateProviderScanMode()V

    .line 333
    :cond_98
    monitor-exit v0

    return-void

    :goto_9a
    monitor-exit v0
    :try_end_9b
    .catchall {:try_start_7 .. :try_end_9b} :catchall_18

    throw p0
.end method
