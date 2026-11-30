.class public Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;
.super Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;
.source "DiscoveryRegistration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;
    }
.end annotation


# static fields
.field static final ON_LOST_TIME_OUT_MS:I = 0x2710


# instance fields
.field private final mAlarmExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private final mAppOpsManager:Landroid/app/AppOpsManager;

.field private final mCallerIdentity:Lcom/android/server/nearby/util/identity/CallerIdentity;

.field private final mDiscoveredDevices:Ljava/util/Map;

.field private final mDiscoveryOnLostAlarmPerDevice:Ljava/util/Map;

.field final mMultiplexerLock:Ljava/lang/Object;

.field private final mOwner:Lcom/android/server/nearby/managers/ListenerMultiplexer;

.field private final mScanRequest:Landroid/nearby/ScanRequest;


# direct methods
.method public static synthetic $r8$lambda$FZcu8H09avUOU6iXO8T2VdRrPwk(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->lambda$reportDeviceLost$0(J)V

    return-void
.end method

.method public static synthetic $r8$lambda$JhykQdngrNK8LCh0wzlODI1j1Z4(Landroid/nearby/ScanFilter;)Z
    .registers 2

    .line 295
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

.method public static synthetic $r8$lambda$LOj-UylMgRiSfRxUskDzbh3qGoM(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;JLandroid/nearby/NearbyDeviceParcelable;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->lambda$reportUpdated$2(JLandroid/nearby/NearbyDeviceParcelable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$boiztp7ws9dNbMTfdctxNHYKeyw(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;JLandroid/nearby/NearbyDeviceParcelable;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->lambda$reportDiscovered$1(JLandroid/nearby/NearbyDeviceParcelable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oRU8pJaobJLe6tcQHAcr2R8HaDM(ILandroid/nearby/IScanListener;)V
    .registers 2

    .line 248
    invoke-interface {p1, p0}, Landroid/nearby/IScanListener;->onError(I)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/nearby/managers/ListenerMultiplexer;Landroid/nearby/ScanRequest;Landroid/nearby/IScanListener;Ljava/util/concurrent/Executor;Lcom/android/server/nearby/util/identity/CallerIdentity;Ljava/lang/Object;Landroid/app/AppOpsManager;)V
    .registers 9

    .line 91
    invoke-interface {p3}, Landroid/nearby/IScanListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-direct {p0, v0, p4, p3}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;-><init>(Landroid/os/IBinder;Ljava/util/concurrent/Executor;Ljava/lang/Object;)V

    .line 76
    new-instance p4, Landroid/util/ArrayMap;

    invoke-direct {p4}, Landroid/util/ArrayMap;-><init>()V

    iput-object p4, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveryOnLostAlarmPerDevice:Ljava/util/Map;

    .line 83
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mAlarmExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 92
    iput-object p1, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mOwner:Lcom/android/server/nearby/managers/ListenerMultiplexer;

    .line 93
    iput-object p3, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListener:Ljava/lang/Object;

    .line 94
    iput-object p2, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mScanRequest:Landroid/nearby/ScanRequest;

    .line 95
    iput-object p5, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mCallerIdentity:Lcom/android/server/nearby/util/identity/CallerIdentity;

    .line 96
    iput-object p6, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mMultiplexerLock:Ljava/lang/Object;

    .line 97
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveredDevices:Ljava/util/Map;

    .line 98
    iput-object p7, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mAppOpsManager:Landroid/app/AppOpsManager;

    return-void
.end method

.method private checkIdentity()Z
    .registers 3

    .line 301
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mCallerIdentity:Lcom/android/server/nearby/util/identity/CallerIdentity;

    invoke-static {v0, p0}, Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;->noteDiscoveryResultDelivery(Landroid/app/AppOpsManager;Lcom/android/server/nearby/util/identity/CallerIdentity;)Z

    move-result p0

    if-nez p0, :cond_11

    .line 304
    const-string v0, "NearbyService"

    const-string v1, "[DiscoveryProviderManager] scan permission revoked - not forwarding results for the registration."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    return p0
.end method

.method private filterCheck(Landroid/nearby/NearbyDeviceParcelable;)Z
    .registers 4

    .line 291
    invoke-virtual {p1}, Landroid/nearby/NearbyDeviceParcelable;->getScanType()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_9

    const/4 p0, 0x1

    return p0

    .line 294
    :cond_9
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mScanRequest:Landroid/nearby/ScanRequest;

    invoke-virtual {p0}, Landroid/nearby/ScanRequest;->getScanFilters()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 296
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    .line 295
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 297
    invoke-static {p1, p0}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->presenceFilterMatches(Landroid/nearby/NearbyDeviceParcelable;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$reportDeviceLost$0(J)V
    .registers 6

    .line 168
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 170
    :try_start_3
    iget-object v1, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveredDevices:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveryOnLostAlarmPerDevice:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;

    if-eqz p0, :cond_20

    .line 173
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->cancel()V

    goto :goto_20

    :catchall_1e
    move-exception p0

    goto :goto_22

    .line 175
    :cond_20
    :goto_20
    monitor-exit v0

    return-void

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_1e

    throw p0
.end method

.method private synthetic lambda$reportDiscovered$1(JLandroid/nearby/NearbyDeviceParcelable;)V
    .registers 6

    .line 223
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 226
    :try_start_3
    iget-object v1, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveredDevices:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v1, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    invoke-direct {p0, p3}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->scheduleOnLostAlarm(Landroid/nearby/NearbyDeviceParcelable;)V

    .line 228
    monitor-exit v0

    return-void

    :catchall_11
    move-exception p0

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw p0
.end method

.method private synthetic lambda$reportUpdated$2(JLandroid/nearby/NearbyDeviceParcelable;)V
    .registers 6

    .line 236
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 239
    :try_start_3
    iget-object v1, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveredDevices:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v1, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    invoke-direct {p0, p3}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->scheduleOnLostAlarm(Landroid/nearby/NearbyDeviceParcelable;)V

    .line 241
    monitor-exit v0

    return-void

    :catchall_11
    move-exception p0

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw p0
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

    .line 206
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 209
    :cond_8
    invoke-static {p0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->fromDevice(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult;

    move-result-object p0

    .line 210
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/nearby/ScanFilter;

    .line 211
    check-cast v0, Landroid/nearby/PresenceScanFilter;

    .line 212
    invoke-virtual {p0, v0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->matches(Landroid/nearby/PresenceScanFilter;)Z

    move-result v0

    if-eqz v0, :cond_10

    return v1

    :cond_25
    const/4 p0, 0x0

    return p0
.end method

.method private scheduleOnLostAlarm(Landroid/nearby/NearbyDeviceParcelable;)V
    .registers 6

    .line 312
    invoke-virtual {p1}, Landroid/nearby/NearbyDeviceParcelable;->getDeviceId()J

    move-result-wide v0

    .line 313
    iget-object v2, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveryOnLostAlarmPerDevice:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;

    if-nez v2, :cond_22

    .line 315
    new-instance v2, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;

    iget-object v3, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mAlarmExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-direct {v2, p0, p1, v3}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;-><init>(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;Landroid/nearby/NearbyDeviceParcelable;Ljava/util/concurrent/ScheduledExecutorService;)V

    .line 316
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveryOnLostAlarmPerDevice:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    :cond_22
    invoke-virtual {v2}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->start()V

    .line 319
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "DiscoveryProviderManager updated state for "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/nearby/NearbyDeviceParcelable;->getDeviceId()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NearbyService"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 145
    instance-of v0, p1, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    .line 146
    check-cast p1, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;

    .line 147
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mScanRequest:Landroid/nearby/ScanRequest;

    iget-object v2, p1, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mScanRequest:Landroid/nearby/ScanRequest;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListener:Ljava/lang/Object;

    iget-object p1, p1, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListener:Ljava/lang/Object;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    return v1
.end method

.method public getActions()Ljava/util/Set;
    .registers 4

    .line 112
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 113
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mScanRequest:Landroid/nearby/ScanRequest;

    invoke-virtual {p0}, Landroid/nearby/ScanRequest;->getScanFilters()Ljava/util/List;

    move-result-object p0

    .line 114
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/nearby/ScanFilter;

    .line 115
    instance-of v2, v1, Landroid/nearby/PresenceScanFilter;

    if-eqz v2, :cond_f

    .line 116
    check-cast v1, Landroid/nearby/PresenceScanFilter;

    invoke-virtual {v1}, Landroid/nearby/PresenceScanFilter;->getPresenceActions()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_f

    .line 119
    :cond_29
    invoke-static {v0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method getDiscoveryOnLostAlarms()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;",
            ">;"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 139
    :try_start_3
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveryOnLostAlarmPerDevice:Ljava/util/Map;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 140
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getOwner()Lcom/android/server/nearby/managers/ListenerMultiplexer;
    .registers 1

    .line 161
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mOwner:Lcom/android/server/nearby/managers/ListenerMultiplexer;

    return-object p0
.end method

.method public getPresenceScanFilters()Ljava/util/Set;
    .registers 5

    .line 126
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 127
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mScanRequest:Landroid/nearby/ScanRequest;

    invoke-virtual {p0}, Landroid/nearby/ScanRequest;->getScanFilters()Ljava/util/List;

    move-result-object p0

    .line 128
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/nearby/ScanFilter;

    .line 129
    invoke-virtual {v1}, Landroid/nearby/ScanFilter;->getType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_f

    .line 130
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 133
    :cond_26
    invoke-static {v0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public getScanRequest()Landroid/nearby/ScanRequest;
    .registers 1

    .line 105
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mScanRequest:Landroid/nearby/ScanRequest;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 155
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListener:Ljava/lang/Object;

    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mScanRequest:Landroid/nearby/ScanRequest;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public onNearbyDeviceDiscovered(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;
    .registers 8

    .line 184
    invoke-direct {p0, p1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->filterCheck(Landroid/nearby/NearbyDeviceParcelable;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 185
    const-string p0, "NearbyService"

    const-string p1, "presence filter does not match for the scanned Presence Device"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 188
    :cond_f
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 189
    :try_start_12
    invoke-virtual {p1}, Landroid/nearby/NearbyDeviceParcelable;->getDeviceId()J

    move-result-wide v2

    .line 190
    iget-object v4, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveredDevices:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    .line 191
    invoke-direct {p0, p1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->scheduleOnLostAlarm(Landroid/nearby/NearbyDeviceParcelable;)V

    if-eqz v4, :cond_41

    .line 193
    iget-object v4, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mDiscoveredDevices:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/nearby/NearbyDeviceParcelable;

    .line 194
    invoke-virtual {p1, v2}, Landroid/nearby/NearbyDeviceParcelable;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 195
    monitor-exit v0

    return-object v1

    :catchall_39
    move-exception p0

    goto :goto_47

    .line 197
    :cond_3b
    invoke-virtual {p0, p1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->reportUpdated(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 199
    :cond_41
    invoke-virtual {p0, p1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->reportDiscovered(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 200
    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_12 .. :try_end_48} :catchall_39

    throw p0
.end method

.method reportDeviceLost(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/nearby/NearbyDeviceParcelable;",
            ")",
            "Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;"
        }
    .end annotation

    .line 166
    invoke-virtual {p1}, Landroid/nearby/NearbyDeviceParcelable;->getDeviceId()J

    move-result-wide v0

    .line 167
    new-instance v2, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, v1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;J)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1, v2}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->reportResult(ILandroid/nearby/NearbyDeviceParcelable;Ljava/lang/Runnable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    move-result-object p0

    return-object p0
.end method

.method reportDiscovered(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;
    .registers 5

    .line 221
    invoke-virtual {p1}, Landroid/nearby/NearbyDeviceParcelable;->getDeviceId()J

    move-result-wide v0

    .line 222
    new-instance v2, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0, v1, p1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;JLandroid/nearby/NearbyDeviceParcelable;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, v2}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->reportResult(ILandroid/nearby/NearbyDeviceParcelable;Ljava/lang/Runnable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    move-result-object p0

    return-object p0
.end method

.method public reportError(I)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;
    .registers 2

    .line 248
    new-instance p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda1;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda1;-><init>(I)V

    return-object p0
.end method

.method reportResult(ILandroid/nearby/NearbyDeviceParcelable;Ljava/lang/Runnable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;
    .registers 5

    .line 257
    invoke-direct {p0}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->checkIdentity()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p1, 0x3

    .line 258
    invoke-virtual {p0, p1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->reportError(I)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    move-result-object p0

    return-object p0

    .line 261
    :cond_c
    new-instance v0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;-><init>(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;ILandroid/nearby/NearbyDeviceParcelable;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method reportUpdated(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;
    .registers 5

    .line 234
    invoke-virtual {p1}, Landroid/nearby/NearbyDeviceParcelable;->getDeviceId()J

    move-result-wide v0

    .line 235
    new-instance v2, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, v1, p1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;JLandroid/nearby/NearbyDeviceParcelable;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1, v2}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->reportResult(ILandroid/nearby/NearbyDeviceParcelable;Ljava/lang/Runnable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    move-result-object p0

    return-object p0
.end method
