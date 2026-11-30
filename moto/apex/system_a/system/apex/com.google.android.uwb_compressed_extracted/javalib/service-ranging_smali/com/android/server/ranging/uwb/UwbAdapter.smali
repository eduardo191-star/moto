.class public Lcom/android/server/ranging/uwb/UwbAdapter;
.super Ljava/lang/Object;
.source "UwbAdapter.java"

# interfaces
.implements Lcom/android/server/ranging/RangingAdapter;


# static fields
.field private static final TAG:Ljava/lang/String; = "UwbAdapter"


# instance fields
.field private final mAttributionSource:Landroid/content/AttributionSource;

.field private mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

.field private final mContext:Landroid/content/Context;

.field private mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

.field private final mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

.field mIsBackgroundRangingSupported:Z

.field private mIsDlTdoaSession:Z

.field private final mLock:Ljava/lang/Object;

.field private mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

.field private final mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

.field private final mRangingInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mStateMachine:Lcom/android/server/ranging/common/StateMachine;

.field private final mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

.field private final mUwbClientResultHandlers:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;

.field private final mUwbListener:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;


# direct methods
.method public static synthetic $r8$lambda$REnWEdKLS6HnBc_hVBXka0WQvy8(Lcom/android/server/ranging/uwb/UwbAdapter;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->lambda$start$0()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$TEtRco-xIDT-mVA8WiwEZtoudEw(Lcom/android/server/ranging/uwb/UwbAdapter;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->lambda$appMovedToBackground$3()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rBGqdVaEwTtonREB2JIdSSEg6tY(Lcom/android/server/ranging/uwb/UwbAdapter;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->lambda$addPeer$1(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$s6ICCWyTMAMHKeV2HzIVb6W7QUM(Lcom/android/server/ranging/uwb/UwbAdapter;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->lambda$removePeer$2(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ukHjNCfwaT6yBm3nNR45D-j-mvA(Lcom/android/server/ranging/uwb/UwbAdapter;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->lambda$appMovedToForeground$4()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAttributionSource(Lcom/android/server/ranging/uwb/UwbAdapter;)Landroid/content/AttributionSource;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mAttributionSource:Landroid/content/AttributionSource;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallbacks(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/ranging/uwb/UwbAdapter;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsDlTdoaSession(Lcom/android/server/ranging/uwb/UwbAdapter;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mIsDlTdoaSession:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/ranging/uwb/UwbAdapter;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeers(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/x/ranging/com/google/common/collect/BiMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateMachine(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/common/StateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbClient(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/ranging/uwb/backend/internal/RangingDevice;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcloseForReason(Lcom/android/server/ranging/uwb/UwbAdapter;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->closeForReason(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/uwb/UwbAdapter;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Landroid/content/AttributionSource;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;I)V
    .registers 7

    .line 108
    invoke-static {p1, p4, p6}, Lcom/android/server/ranging/uwb/UwbAdapter;->getBackendDevice(Landroid/content/Context;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;I)Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    move-result-object p6

    .line 107
    invoke-direct/range {p0 .. p6}, Lcom/android/server/ranging/uwb/UwbAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Landroid/content/AttributionSource;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;Lcom/android/ranging/uwb/backend/internal/RangingDevice;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Landroid/content/AttributionSource;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;Lcom/android/ranging/uwb/backend/internal/RangingDevice;)V
    .registers 9

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter;Lcom/android/server/ranging/uwb/UwbAdapter-IA;)V

    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClientResultHandlers:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;

    .line 83
    new-instance v0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter;Lcom/android/server/ranging/uwb/UwbAdapter-IA;)V

    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbListener:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    const/4 v0, 0x0

    .line 87
    iput-boolean v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mIsDlTdoaSession:Z

    .line 137
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/RangingTechnology;->isSupported(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_8e

    .line 140
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mContext:Landroid/content/Context;

    .line 141
    iput-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 142
    new-instance p1, Lcom/android/server/ranging/common/StateMachine;

    sget-object v0, Lcom/android/server/ranging/uwb/UwbAdapter$State;->STOPPED:Lcom/android/server/ranging/uwb/UwbAdapter$State;

    invoke-direct {p1, v0, p5}, Lcom/android/server/ranging/common/StateMachine;-><init>(Ljava/lang/Enum;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 143
    iput-object p5, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mLock:Ljava/lang/Object;

    .line 144
    iput-object p6, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    .line 145
    iput-object p4, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    .line 146
    iput-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 147
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->create()Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    move-result-object p1

    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/collect/Maps;->synchronizedBiMap(Lcom/android/x/ranging/com/google/common/collect/BiMap;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    .line 148
    new-instance p1, Lcom/android/server/ranging/common/DataNotificationManager;

    new-instance p4, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {p4}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 149
    invoke-virtual {p4}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object p4

    new-instance p5, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {p5}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 150
    invoke-virtual {p5}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object p5

    invoke-direct {p1, p4, p5}, Lcom/android/server/ranging/common/DataNotificationManager;-><init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 152
    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda6;

    invoke-direct {p2}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda6;-><init>()V

    .line 153
    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda7;

    invoke-direct {p2}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda7;-><init>()V

    .line 154
    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda8;

    invoke-direct {p2}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda8;-><init>()V

    .line 155
    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda9;

    invoke-direct {p2}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda9;-><init>()V

    .line 156
    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    .line 157
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mIsBackgroundRangingSupported:Z

    .line 158
    iput-object p3, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mAttributionSource:Landroid/content/AttributionSource;

    return-void

    .line 138
    :cond_8e
    const-string p0, "UWB system feature not found."

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private clear()V
    .registers 2

    const/4 v0, 0x0

    .line 519
    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 520
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    .line 521
    iput-boolean v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mIsDlTdoaSession:Z

    return-void
.end method

.method private closeForReason(I)V
    .registers 5

    .line 504
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 505
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/uwb/UwbAdapter$State;->STOPPED:Lcom/android/server/ranging/uwb/UwbAdapter$State;

    invoke-virtual {v1, v2}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 506
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    if-nez v1, :cond_19

    .line 507
    sget-object p0, Lcom/android/server/ranging/uwb/UwbAdapter;->TAG:Ljava/lang/String;

    const-string p1, "Callback is empty."

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    goto :goto_3a

    .line 510
    :cond_19
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_30

    .line 511
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    iget-object v2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-static {v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStopped(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;I)V

    .line 513
    :cond_30
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-interface {v1, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onClosed(I)V

    .line 514
    invoke-direct {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->clear()V

    .line 515
    monitor-exit v0

    return-void

    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_17

    throw p0
.end method

.method public static convertConfidence(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    const/4 v0, 0x2

    if-eq p0, v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    return v0
.end method

.method public static convertStatus(I)I
    .registers 3

    .line 0
    const/4 v0, 0x0

    if-eqz p0, :cond_15

    const/4 v1, 0x1

    if-eq p0, v1, :cond_13

    const/4 v1, 0x2

    if-eq p0, v1, :cond_13

    const/4 v1, 0x3

    if-eq p0, v1, :cond_13

    const/4 v1, 0x4

    if-eq p0, v1, :cond_13

    const/4 v1, 0x5

    if-eq p0, v1, :cond_13

    return v0

    :cond_13
    const/4 p0, 0x6

    return p0

    :cond_15
    return v0
.end method

.method private static dlTdoaAsBackendParameters(Lcom/android/server/ranging/uwb/DlTdoaConfig;)Lcom/android/ranging/uwb/backend/internal/RangingParameters;
    .registers 11

    .line 587
    invoke-virtual {p0}, Lcom/android/server/ranging/uwb/DlTdoaConfig;->getParams()Landroid/ranging/uwb/DlTdoaRangingParams;

    move-result-object v0

    .line 589
    new-instance v1, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;

    invoke-direct {v1}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;-><init>()V

    .line 592
    invoke-virtual {p0}, Lcom/android/server/ranging/uwb/DlTdoaConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object p0

    invoke-virtual {p0}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result p0

    .line 591
    invoke-virtual {v1, p0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;->setRangeMaxNumberOfMeasurements(I)Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;

    move-result-object p0

    .line 593
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;->build()Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    move-result-object v6

    .line 595
    new-instance v1, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;

    .line 596
    invoke-virtual {v0}, Landroid/ranging/uwb/DlTdoaRangingParams;->getSessionId()I

    move-result v2

    .line 597
    invoke-virtual {v0}, Landroid/ranging/uwb/DlTdoaRangingParams;->getSessionKeyInfo()[B

    move-result-object v3

    .line 598
    invoke-virtual {v0}, Landroid/ranging/uwb/DlTdoaRangingParams;->getComplexChannel()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbConfig;->toBackend(Landroid/ranging/uwb/UwbComplexChannel;)Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object v4

    .line 599
    invoke-virtual {v0}, Landroid/ranging/uwb/DlTdoaRangingParams;->getSlotDuration()I

    move-result v5

    .line 601
    invoke-virtual {v0}, Landroid/ranging/uwb/DlTdoaRangingParams;->getRangingIntervalMillis()I

    move-result v7

    .line 602
    invoke-virtual {v0}, Landroid/ranging/uwb/DlTdoaRangingParams;->getSlotsPerRangingRound()I

    move-result v8

    .line 603
    invoke-virtual {v0}, Landroid/ranging/uwb/DlTdoaRangingParams;->getRangingRoundIndexes()[B

    move-result-object v9

    invoke-direct/range {v1 .. v9}, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;-><init>(I[BLcom/android/ranging/uwb/backend/internal/UwbComplexChannel;ILcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;II[B)V

    return-object v1
.end method

.method private static getBackendDevice(Landroid/content/Context;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;I)Lcom/android/ranging/uwb/backend/internal/RangingDevice;
    .registers 4

    if-eqz p2, :cond_19

    const/4 v0, 0x1

    if-eq p2, v0, :cond_14

    const/4 v0, 0x2

    if-ne p2, v0, :cond_d

    .line 121
    invoke-static {p0, p1}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->getRangingTag(Landroid/content/Context;Ljava/util/concurrent/ExecutorService;)Lcom/android/ranging/uwb/backend/internal/RangingTag;

    move-result-object p0

    return-object p0

    .line 123
    :cond_d
    const-string p0, "Invalid device role: "

    invoke-static {p0, p2}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 117
    :cond_14
    invoke-static {p0, p1}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->getController(Landroid/content/Context;Ljava/util/concurrent/ExecutorService;)Lcom/android/ranging/uwb/backend/internal/RangingController;

    move-result-object p0

    return-object p0

    .line 119
    :cond_19
    invoke-static {p0, p1}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->getControlee(Landroid/content/Context;Ljava/util/concurrent/ExecutorService;)Lcom/android/ranging/uwb/backend/internal/RangingControlee;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$addPeer$1(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Ljava/lang/Integer;
    .registers 2

    .line 248
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    check-cast p0, Lcom/android/ranging/uwb/backend/internal/RangingController;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingController;->addControlee(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$appMovedToBackground$3()Ljava/lang/Integer;
    .registers 2

    .line 284
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 285
    invoke-virtual {p0}, Lcom/android/server/ranging/common/DataNotificationManager;->getCurrentConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbConfig;->toBackend(Landroid/ranging/DataNotificationConfig;)Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object p0

    .line 284
    invoke-virtual {v0, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->reconfigureRangeDataNtfConfig(Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$appMovedToForeground$4()Ljava/lang/Integer;
    .registers 2

    .line 295
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 296
    invoke-virtual {p0}, Lcom/android/server/ranging/common/DataNotificationManager;->getCurrentConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbConfig;->toBackend(Landroid/ranging/DataNotificationConfig;)Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object p0

    .line 295
    invoke-virtual {v0, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->reconfigureRangeDataNtfConfig(Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removePeer$2(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Ljava/lang/Integer;
    .registers 2

    .line 263
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    check-cast p0, Lcom/android/ranging/uwb/backend/internal/RangingController;

    .line 264
    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingController;->removeControlee(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)I

    move-result p0

    .line 263
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$start$0()Ljava/lang/Integer;
    .registers 2

    .line 228
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbListener:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    invoke-virtual {v0, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->startRanging(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addPeer(Landroid/ranging/raw/RawResponderRangingConfig;)V
    .registers 5

    .line 239
    sget-object v0, Lcom/android/server/ranging/uwb/UwbAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Add peer called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    instance-of v0, v0, Lcom/android/ranging/uwb/backend/internal/RangingController;

    if-eqz v0, :cond_38

    .line 242
    invoke-virtual {p1}, Landroid/ranging/raw/RawResponderRangingConfig;->getRawRangingDevice()Landroid/ranging/raw/RawRangingDevice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/raw/RawRangingDevice;->getUwbRangingParams()Landroid/ranging/uwb/UwbRangingParams;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/uwb/UwbRangingParams;->getPeerAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object v0

    .line 245
    invoke-virtual {v0}, Landroid/ranging/uwb/UwbAddress;->getAddressBytes()[B

    move-result-object v1

    .line 244
    invoke-static {v1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->fromBytes([B)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v1

    .line 246
    iget-object v2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    invoke-virtual {p1}, Landroid/ranging/raw/RawResponderRangingConfig;->getRawRangingDevice()Landroid/ranging/raw/RawRangingDevice;

    move-result-object p1

    invoke-virtual {p1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object p1

    invoke-interface {v2, p1, v0}, Lcom/android/x/ranging/com/google/common/collect/BiMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    new-instance p1, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, v1}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {p1, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->submit(Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    :cond_38
    return-void
.end method

.method public appInBackgroundTimeout()V
    .registers 2

    .line 303
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mIsBackgroundRangingSupported:Z

    if-nez v0, :cond_b

    .line 304
    invoke-virtual {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->stop()V

    :cond_b
    return-void
.end method

.method public appMovedToBackground()V
    .registers 2

    .line 281
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    if-eqz v0, :cond_15

    .line 282
    invoke-virtual {v0}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToBackground()V

    .line 283
    new-instance v0, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter;)V

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->submit(Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    :cond_15
    return-void
.end method

.method public appMovedToForeground()V
    .registers 2

    .line 292
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    if-eqz v0, :cond_15

    .line 293
    invoke-virtual {v0}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToForeground()V

    .line 294
    new-instance v0, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter;)V

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->submit(Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    :cond_15
    return-void
.end method

.method public isDynamicUpdatePeersSupported()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public reconfigureRangingInterval(I)V
    .registers 4

    .line 273
    sget-object v0, Lcom/android/server/ranging/uwb/UwbAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Reconfigure ranging interval called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    instance-of v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;

    if-eqz v0, :cond_12

    .line 275
    check-cast p0, Lcom/android/ranging/uwb/backend/internal/RangingController;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingController;->setBlockStriding(I)I

    :cond_12
    return-void
.end method

.method public removePeer(Landroid/ranging/RangingDevice;)V
    .registers 4

    .line 255
    sget-object v0, Lcom/android/server/ranging/uwb/UwbAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Remove peer called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    instance-of v0, v0, Lcom/android/ranging/uwb/backend/internal/RangingController;

    if-eqz v0, :cond_39

    .line 257
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    monitor-enter v0

    .line 258
    :try_start_10
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 259
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    .line 261
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbAddress;->getAddressBytes()[B

    move-result-object p1

    .line 260
    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->fromBytes([B)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p1

    .line 262
    new-instance v1, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {v1, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->submit(Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    goto :goto_35

    :catchall_33
    move-exception p0

    goto :goto_37

    .line 267
    :cond_35
    :goto_35
    monitor-exit v0

    return-void

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_10 .. :try_end_38} :catchall_33

    throw p0

    :cond_39
    return-void
.end method

.method public start(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/content/AttributionSource;Lcom/android/server/ranging/RangingAdapter$Callback;)V
    .registers 6

    .line 172
    sget-object v0, Lcom/android/server/ranging/uwb/UwbAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Start called."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    iput-object p3, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 174
    iput-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    .line 175
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object p3, Lcom/android/server/ranging/uwb/UwbAdapter$State;->STOPPED:Lcom/android/server/ranging/uwb/UwbAdapter$State;

    sget-object v1, Lcom/android/server/ranging/uwb/UwbAdapter$State;->STARTED:Lcom/android/server/ranging/uwb/UwbAdapter$State;

    invoke-virtual {p2, p3, v1}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result p2

    const/4 p3, 0x6

    if-nez p2, :cond_21

    .line 176
    const-string p1, "Attempted to start adapter when it was already started"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    invoke-direct {p0, p3}, Lcom/android/server/ranging/uwb/UwbAdapter;->closeForReason(I)V

    return-void

    .line 181
    :cond_21
    instance-of p2, p1, Lcom/android/server/ranging/uwb/UwbConfig;

    if-eqz p2, :cond_a8

    check-cast p1, Lcom/android/server/ranging/uwb/UwbConfig;

    .line 182
    new-instance p2, Lcom/android/server/ranging/common/DataNotificationManager;

    .line 183
    invoke-virtual {p1}, Lcom/android/server/ranging/uwb/UwbConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object p3

    invoke-virtual {p3}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object p3

    .line 184
    invoke-virtual {p1}, Lcom/android/server/ranging/uwb/UwbConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v1

    invoke-virtual {v1}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object v1

    invoke-direct {p2, p3, v1}, Lcom/android/server/ranging/common/DataNotificationManager;-><init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V

    iput-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 185
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz p2, :cond_67

    iget-object p3, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 187
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getUid()I

    move-result p2

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    .line 188
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 186
    invoke-virtual {p3, p2, v1}, Lcom/android/server/ranging/RangingInjector;->isForegroundAppOrService(ILjava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_67

    .line 189
    iget-boolean p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mIsBackgroundRangingSupported:Z

    if-nez p2, :cond_62

    .line 190
    const-string p1, "Background ranging is not supported"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x7

    .line 191
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->closeForReason(I)V

    return-void

    .line 194
    :cond_62
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    invoke-virtual {p2}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToBackground()V

    .line 197
    :cond_67
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mPeers:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    invoke-virtual {p1}, Lcom/android/server/ranging/uwb/UwbConfig;->getPeerAddresses()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    move-result-object p3

    invoke-interface {p2, p3}, Lcom/android/x/ranging/com/google/common/collect/BiMap;->putAll(Ljava/util/Map;)V

    .line 198
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p3, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 199
    invoke-virtual {p3}, Lcom/android/server/ranging/common/DataNotificationManager;->getCurrentConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/android/server/ranging/uwb/UwbConfig;->asBackendParameters(Landroid/ranging/DataNotificationConfig;)Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    move-result-object p3

    .line 198
    invoke-virtual {p2, p3}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->setRangingParameters(Lcom/android/ranging/uwb/backend/internal/RangingParameters;)V

    .line 200
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-virtual {p1}, Lcom/android/server/ranging/uwb/UwbConfig;->getParameters()Landroid/ranging/uwb/UwbRangingParams;

    move-result-object p3

    invoke-virtual {p3}, Landroid/ranging/uwb/UwbRangingParams;->getDeviceAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object p3

    invoke-static {p3}, Lcom/android/server/ranging/uwb/UwbConfig;->toBackend(Landroid/ranging/uwb/UwbAddress;)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->setLocalAddress(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V

    .line 201
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    instance-of p3, p2, Lcom/android/ranging/uwb/backend/internal/RangingController;

    if-eqz p3, :cond_de

    check-cast p2, Lcom/android/ranging/uwb/backend/internal/RangingController;

    .line 203
    invoke-virtual {p1}, Lcom/android/server/ranging/uwb/UwbConfig;->getParameters()Landroid/ranging/uwb/UwbRangingParams;

    move-result-object p1

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getComplexChannel()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfig;->toBackend(Landroid/ranging/uwb/UwbComplexChannel;)Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object p1

    .line 202
    invoke-virtual {p2, p1}, Lcom/android/ranging/uwb/backend/internal/RangingController;->setComplexChannel(Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;)V

    goto :goto_de

    .line 205
    :cond_a8
    instance-of p2, p1, Lcom/android/server/ranging/uwb/DlTdoaConfig;

    if-eqz p2, :cond_10f

    check-cast p1, Lcom/android/server/ranging/uwb/DlTdoaConfig;

    const/4 p2, 0x1

    .line 206
    iput-boolean p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mIsDlTdoaSession:Z

    .line 208
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    .line 209
    invoke-virtual {p1}, Lcom/android/server/ranging/uwb/DlTdoaConfig;->getDeviceAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object p3

    invoke-static {p3}, Lcom/android/server/ranging/uwb/UwbConfig;->toBackend(Landroid/ranging/uwb/UwbAddress;)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p3

    .line 208
    invoke-virtual {p2, p3}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->setLocalAddress(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V

    .line 210
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    instance-of p3, p2, Lcom/android/ranging/uwb/backend/internal/RangingTag;

    if-eqz p3, :cond_d5

    .line 211
    check-cast p2, Lcom/android/ranging/uwb/backend/internal/RangingTag;

    .line 212
    invoke-virtual {p1}, Lcom/android/server/ranging/uwb/DlTdoaConfig;->getParams()Landroid/ranging/uwb/DlTdoaRangingParams;

    move-result-object p3

    invoke-virtual {p3}, Landroid/ranging/uwb/DlTdoaRangingParams;->getComplexChannel()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object p3

    invoke-static {p3}, Lcom/android/server/ranging/uwb/UwbConfig;->toBackend(Landroid/ranging/uwb/UwbComplexChannel;)Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/android/ranging/uwb/backend/internal/RangingTag;->setComplexChannel(Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;)V

    .line 214
    :cond_d5
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    .line 215
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->dlTdoaAsBackendParameters(Lcom/android/server/ranging/uwb/DlTdoaConfig;)Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    move-result-object p1

    .line 214
    invoke-virtual {p2, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->setRangingParameters(Lcom/android/ranging/uwb/backend/internal/RangingParameters;)V

    .line 221
    :cond_de
    :goto_de
    iget-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isHwTurnOffEnabled()Z

    move-result p1

    if-eqz p1, :cond_fa

    .line 222
    iget-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mContext:Landroid/content/Context;

    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-static {p1, p2}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->enable(Landroid/content/Context;Landroid/content/AttributionSource;)Z

    move-result p1

    if-nez p1, :cond_fa

    .line 223
    const-string p1, "Failed enabling UWB Hardware"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x3

    .line 224
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->closeForReason(I)V

    return-void

    .line 228
    :cond_fa
    new-instance p1, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter;)V

    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->submit(Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    .line 229
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClientResultHandlers:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;

    iget-object p2, p2, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;->startRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {p1, p2, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->addCallback(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    return-void

    .line 217
    :cond_10f
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Tried to start adapter with invalid ranging parameters: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-interface {p0, p3}, Lcom/android/server/ranging/RangingAdapter$Callback;->onClosed(I)V

    return-void
.end method

.method public stop()V
    .registers 5

    .line 310
    sget-object v0, Lcom/android/server/ranging/uwb/UwbAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Stop called."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/uwb/UwbAdapter$State;->STARTED:Lcom/android/server/ranging/uwb/UwbAdapter$State;

    sget-object v3, Lcom/android/server/ranging/uwb/UwbAdapter$State;->STOPPED:Lcom/android/server/ranging/uwb/UwbAdapter$State;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 312
    const-string p0, "Attempted to stop adapter when it was already stopped"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 315
    :cond_19
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClient:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda3;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)V

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {v1, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->submit(Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 316
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mUwbClientResultHandlers:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;

    iget-object v1, v1, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;->stopRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {v0, v1, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->addCallback(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    return-void
.end method
