.class public abstract Lcom/android/server/ranging/session/BaseRangingSession;
.super Ljava/lang/Object;
.source "BaseRangingSession.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BaseRangingSession"


# instance fields
.field private final mAdapterExecutor:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

.field private final mAdapters:Ljava/util/concurrent/ConcurrentMap;

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mAttributionSource:Landroid/content/AttributionSource;

.field protected final mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

.field protected final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private final mPeers:Ljava/util/concurrent/ConcurrentMap;

.field protected final mSessionConfig:Landroid/ranging/SessionConfig;

.field protected final mSessionHandle:Landroid/ranging/SessionHandle;

.field protected final mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

.field private final mStateMachine:Lcom/android/server/ranging/common/StateMachine;

.field private final mStopReasonOverride:Ljava/util/concurrent/ConcurrentMap;


# direct methods
.method public static synthetic $r8$lambda$4O4Cvlu1PiYwVcOlCl4LXQlAfcc(Lcom/android/server/ranging/session/BaseRangingSession;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/ranging/RangingDevice;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/BaseRangingSession;->lambda$start$1(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/ranging/RangingDevice;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OnrNqn1Q270UuuUlQREnkwP25GM(Lcom/android/server/ranging/session/BaseRangingSession;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/session/BaseRangingSession;->lambda$startNonPrivilegedBgAppTimerIfNotSet$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$WVsABndCNEp6RUnX7YyNk8MbyTo(Lcom/android/server/ranging/session/BaseRangingSession;Landroid/ranging/RangingDevice;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/session/Peer;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/BaseRangingSession;->lambda$addPeer$2(Landroid/ranging/RangingDevice;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/session/Peer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ov7URwF7qr2AgBX4xc7wdAEjt88(Lcom/android/server/ranging/session/BaseRangingSession;Landroid/ranging/RangingDevice;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/session/Peer;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/BaseRangingSession;->lambda$start$0(Landroid/ranging/RangingDevice;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/session/Peer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAdapters(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeers(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateMachine(Lcom/android/server/ranging/session/BaseRangingSession;)Lcom/android/server/ranging/common/StateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStopReasonOverride(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mStopReasonOverride:Ljava/util/concurrent/ConcurrentMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/session/BaseRangingSession;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;)V
    .registers 7

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p3, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 113
    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAttributionSource:Landroid/content/AttributionSource;

    .line 114
    iput-object p2, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 115
    iput-object p4, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 116
    iput-object p5, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    .line 117
    iput-object p6, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapterExecutor:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    .line 118
    new-instance p1, Lcom/android/server/ranging/common/StateMachine;

    sget-object p2, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    invoke-direct {p1, p2, p0}, Lcom/android/server/ranging/common/StateMachine;-><init>(Ljava/lang/Enum;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 119
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentMap;

    .line 120
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    .line 121
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mStopReasonOverride:Ljava/util/concurrent/ConcurrentMap;

    .line 122
    invoke-virtual {p3}, Lcom/android/server/ranging/RangingInjector;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class p2, Landroid/app/AlarmManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAlarmManager:Landroid/app/AlarmManager;

    .line 123
    new-instance p1, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    invoke-direct {p1, p6}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    return-void
.end method

.method private createPeer(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/session/Peer;
    .registers 11

    .line 182
    new-instance v0, Lcom/android/server/ranging/session/Peer;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->getPeerType(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/DeviceType;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionHandle:Landroid/ranging/SessionHandle;

    iget-object v4, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionConfig:Landroid/ranging/SessionConfig;

    new-instance v5, Lcom/android/server/ranging/session/BaseRangingSession$FusionEngineListener;

    invoke-direct {v5, p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession$FusionEngineListener;-><init>(Lcom/android/server/ranging/session/BaseRangingSession;Landroid/ranging/RangingDevice;)V

    iget-object v6, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v7, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapterExecutor:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    iget-object v8, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/android/server/ranging/session/Peer;-><init>(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/packets/DeviceType;Landroid/ranging/SessionHandle;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/fusion/FusionEngine$Callback;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V

    return-object v0
.end method

.method private synthetic lambda$addPeer$2(Landroid/ranging/RangingDevice;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/session/Peer;
    .registers 3

    .line 174
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->createPeer(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/session/Peer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$start$0(Landroid/ranging/RangingDevice;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/session/Peer;
    .registers 3

    .line 154
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->createPeer(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/session/Peer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$start$1(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/ranging/RangingDevice;)V
    .registers 5

    .line 154
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentMap;

    new-instance v1, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2}, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/ranging/session/BaseRangingSession;Landroid/ranging/RangingDevice;)V

    invoke-interface {v0, p2, v1}, Ljava/util/concurrent/ConcurrentMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/session/Peer;

    .line 155
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/session/Peer;->setUsingTechnology(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;)V

    return-void
.end method

.method private synthetic lambda$startNonPrivilegedBgAppTimerIfNotSet$3()V
    .registers 3

    .line 226
    sget-object v0, Lcom/android/server/ranging/session/BaseRangingSession;->TAG:Ljava/lang/String;

    const-string v1, "Non-privileged app in background for longer than timeout"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    invoke-virtual {p0}, Lcom/android/server/ranging/session/BaseRangingSession;->appInBackgroundTimeout()V

    return-void
.end method

.method private startNonPrivilegedBgAppTimerIfNotSet()V
    .registers 9

    .line 224
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    if-nez v0, :cond_24

    .line 225
    new-instance v0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/session/BaseRangingSession;)V

    iput-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 229
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAlarmManager:Landroid/app/AlarmManager;

    .line 230
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/32 v4, 0xea60

    add-long v3, v2, v4

    iget-object v6, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 233
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getAlarmHandler()Landroid/os/Handler;

    move-result-object v7

    const/4 v2, 0x2

    .line 229
    const-string v5, "RangingSessionNonPrivilegedBgAppTimeout"

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    :cond_24
    return-void
.end method


# virtual methods
.method public declared-synchronized addPeer(Landroid/ranging/raw/RawResponderRangingConfig;)V
    .registers 7

    monitor-enter p0

    .line 171
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 172
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/RangingAdapter;

    invoke-interface {v2}, Lcom/android/server/ranging/RangingAdapter;->isDynamicUpdatePeersSupported()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 173
    invoke-virtual {p1}, Landroid/ranging/raw/RawResponderRangingConfig;->getRawRangingDevice()Landroid/ranging/raw/RawRangingDevice;

    move-result-object v2

    invoke-virtual {v2}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v2

    .line 174
    iget-object v3, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentMap;

    new-instance v4, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v2}, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/session/BaseRangingSession;Landroid/ranging/RangingDevice;)V

    invoke-interface {v3, v2, v4}, Ljava/util/concurrent/ConcurrentMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/session/Peer;

    .line 175
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    invoke-virtual {v2, v3}, Lcom/android/server/ranging/session/Peer;->setUsingTechnology(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;)V

    .line 176
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/RangingAdapter;

    invoke-interface {v1, p1}, Lcom/android/server/ranging/RangingAdapter;->addPeer(Landroid/ranging/raw/RawResponderRangingConfig;)V
    :try_end_4a
    .catchall {:try_start_1 .. :try_end_4a} :catchall_4b

    goto :goto_b

    :catchall_4b
    move-exception p1

    goto :goto_4f

    .line 179
    :cond_4d
    monitor-exit p0

    return-void

    :goto_4f
    :try_start_4f
    monitor-exit p0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4b

    throw p1
.end method

.method public declared-synchronized appForegroundStateUpdated(Z)V
    .registers 4

    monitor-enter p0

    .line 202
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 203
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/RangingAdapter;

    invoke-interface {v1, p1}, Lcom/android/server/ranging/RangingAdapter;->appForegroundStateUpdated(Z)V

    if-nez p1, :cond_28

    .line 205
    invoke-direct {p0}, Lcom/android/server/ranging/session/BaseRangingSession;->startNonPrivilegedBgAppTimerIfNotSet()V

    goto :goto_b

    :catchall_26
    move-exception p1

    goto :goto_2e

    .line 207
    :cond_28
    invoke-virtual {p0}, Lcom/android/server/ranging/session/BaseRangingSession;->stopNonPrivilegedBgAppTimerIfSet()V
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_26

    goto :goto_b

    .line 210
    :cond_2c
    monitor-exit p0

    return-void

    :goto_2e
    :try_start_2e
    monitor-exit p0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_26

    throw p1
.end method

.method public declared-synchronized appInBackgroundTimeout()V
    .registers 3

    monitor-enter p0

    .line 213
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 214
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/RangingAdapter;

    invoke-interface {v1}, Lcom/android/server/ranging/RangingAdapter;->appInBackgroundTimeout()V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_21

    goto :goto_b

    :catchall_21
    move-exception v0

    goto :goto_25

    .line 216
    :cond_23
    monitor-exit p0

    return-void

    :goto_25
    :try_start_25
    monitor-exit p0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_21

    throw v0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 450
    const-string p1, "---- Dump of RangingSession ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 451
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Session handle: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 452
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Attribution source: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 453
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Config: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 454
    const-string p3, "Adapters:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 455
    iget-object p3, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p3}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_4d
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5d

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/RangingAdapter;

    .line 456
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_4d

    .line 458
    :cond_5d
    const-string p3, "Peers:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 459
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_7c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/ranging/session/Peer;

    .line 460
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_6c

    .line 462
    :cond_7c
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method protected getPeerType(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/DeviceType;
    .registers 2

    .line 343
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Unknown:Lcom/android/server/ranging/oob/packets/DeviceType$Unknown;

    return-object p0
.end method

.method protected declared-synchronized getTechnologiesUsedByPeer(Landroid/ranging/RangingDevice;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 3

    monitor-enter p0

    .line 303
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/ranging/session/Peer;

    if-nez p1, :cond_13

    .line 305
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p1
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    monitor-exit p0

    return-object p1

    :catchall_11
    move-exception p1

    goto :goto_1d

    .line 307
    :cond_13
    :try_start_13
    invoke-virtual {p1}, Lcom/android/server/ranging/session/Peer;->getActiveTechnologies()Ljava/util/Set;

    move-result-object p1

    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p1
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_11

    monitor-exit p0

    return-object p1

    :goto_1d
    :try_start_1d
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_11

    throw p1
.end method

.method protected onResults(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V
    .registers 3

    .line 328
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onResults(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V

    return-void
.end method

.method protected onSessionClosed(I)V
    .registers 2

    .line 338
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionClosed(I)V

    return-void
.end method

.method protected onTechnologyStarted(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;)V
    .registers 3

    .line 315
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onTechnologyStarted(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;)V

    return-void
.end method

.method protected onTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;I)V
    .registers 4

    .line 323
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;I)V

    return-void
.end method

.method public declared-synchronized reconfigureInterval(I)V
    .registers 4

    monitor-enter p0

    .line 196
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 197
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/RangingAdapter;

    invoke-interface {v1, p1}, Lcom/android/server/ranging/RangingAdapter;->reconfigureRangingInterval(I)V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_21

    goto :goto_b

    :catchall_21
    move-exception p1

    goto :goto_25

    .line 199
    :cond_23
    monitor-exit p0

    return-void

    :goto_25
    :try_start_25
    monitor-exit p0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_21

    throw p1
.end method

.method public declared-synchronized removePeer(Landroid/ranging/RangingDevice;)V
    .registers 5

    monitor-enter p0

    .line 188
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 189
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/RangingAdapter;

    invoke-interface {v2}, Lcom/android/server/ranging/RangingAdapter;->isDynamicUpdatePeersSupported()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 190
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/RangingAdapter;

    invoke-interface {v1, p1}, Lcom/android/server/ranging/RangingAdapter;->removePeer(Landroid/ranging/RangingDevice;)V
    :try_end_2c
    .catchall {:try_start_1 .. :try_end_2c} :catchall_2d

    goto :goto_b

    :catchall_2d
    move-exception p1

    goto :goto_31

    .line 193
    :cond_2f
    monitor-exit p0

    return-void

    :goto_31
    :try_start_31
    monitor-exit p0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_2d

    throw p1
.end method

.method public declared-synchronized start(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    .registers 10

    monitor-enter p0

    .line 128
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v1, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    sget-object v2, Lcom/android/server/ranging/session/BaseRangingSession$State;->STARTING:Lcom/android/server/ranging/session/BaseRangingSession$State;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 129
    sget-object v0, Lcom/android/server/ranging/session/BaseRangingSession;->TAG:Ljava/lang/String;

    const-string v1, "Starting session"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onConfigurationComplete(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    goto :goto_1d

    :catchall_1a
    move-exception p1

    goto/16 :goto_c6

    .line 133
    :cond_1d
    :goto_1d
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAttributionSource:Landroid/content/AttributionSource;

    .line 134
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/RangingInjector;->getAnyNonPrivilegedAppInAttributionSource(Landroid/content/AttributionSource;)Landroid/content/AttributionSource;

    move-result-object v0

    .line 136
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/x/ranging/com/google/common/collect/Sets;->difference(Ljava/util/Set;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/Sets$SetView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/common/collect/Sets$SetView;->iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;

    move-result-object p1

    :goto_33
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    .line 139
    instance-of v2, v1, Lcom/android/server/ranging/session/ConfigurationManager$UnicastTechnologyConfig;

    if-eqz v2, :cond_4f

    move-object v2, v1

    check-cast v2, Lcom/android/server/ranging/session/ConfigurationManager$UnicastTechnologyConfig;

    .line 140
    invoke-interface {v2}, Lcom/android/server/ranging/session/ConfigurationManager$UnicastTechnologyConfig;->getPeerDevice()Landroid/ranging/RangingDevice;

    move-result-object v2

    invoke-static {v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v2

    goto :goto_63

    .line 141
    :cond_4f
    instance-of v2, v1, Lcom/android/server/ranging/session/ConfigurationManager$MulticastTechnologyConfig;

    if-eqz v2, :cond_5b

    move-object v2, v1

    check-cast v2, Lcom/android/server/ranging/session/ConfigurationManager$MulticastTechnologyConfig;

    .line 142
    invoke-interface {v2}, Lcom/android/server/ranging/session/ConfigurationManager$MulticastTechnologyConfig;->getPeerDevices()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v2

    goto :goto_63

    .line 143
    :cond_5b
    instance-of v2, v1, Lcom/android/server/ranging/uwb/DlTdoaConfig;

    if-eqz v2, :cond_a4

    .line 145
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v2

    .line 153
    :goto_63
    new-instance v3, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v1}, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/ranging/session/BaseRangingSession;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;)V

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->forEach(Ljava/util/function/Consumer;)V

    .line 159
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 161
    iget-object v4, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    iget-object v5, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAttributionSource:Landroid/content/AttributionSource;

    iget-object v6, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapterExecutor:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-virtual {v4, v5, v1, v6, p0}, Lcom/android/server/ranging/RangingInjector;->createAdapter(Landroid/content/AttributionSource;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;)Lcom/android/server/ranging/RangingAdapter;

    move-result-object v4

    .line 163
    iget-object v5, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v5, v1, v4}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    sget-object v5, Lcom/android/server/ranging/session/BaseRangingSession;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Starting ranging with technology : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    new-instance v5, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;

    invoke-direct {v5, p0, v1}, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;-><init>(Lcom/android/server/ranging/session/BaseRangingSession;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;)V

    invoke-interface {v4, v1, v0, v5}, Lcom/android/server/ranging/RangingAdapter;->start(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/content/AttributionSource;Lcom/android/server/ranging/RangingAdapter$Callback;)V

    .line 166
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_33

    .line 147
    :cond_a4
    sget-object p1, Lcom/android/server/ranging/session/BaseRangingSession;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received unknown RangingTechnology subclass "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 147
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x6

    .line 149
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->onSessionClosed(I)V
    :try_end_c2
    .catchall {:try_start_1 .. :try_end_c2} :catchall_1a

    .line 150
    monitor-exit p0

    return-void

    .line 168
    :cond_c4
    monitor-exit p0

    return-void

    :goto_c6
    :try_start_c6
    monitor-exit p0
    :try_end_c7
    .catchall {:try_start_c6 .. :try_end_c7} :catchall_1a

    throw p1
.end method

.method public stop()V
    .registers 2

    const/4 v0, 0x1

    .line 247
    invoke-virtual {p0, v0}, Lcom/android/server/ranging/session/BaseRangingSession;->stop(I)Z

    return-void
.end method

.method protected declared-synchronized stop(I)Z
    .registers 10

    monitor-enter p0

    .line 258
    :try_start_1
    sget-object v0, Lcom/android/server/ranging/session/BaseRangingSession;->TAG:Ljava/lang/String;

    const-string v1, "Stop ranging, stopping all adapters"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPING:Lcom/android/server/ranging/session/BaseRangingSession$State;

    if-eq v1, v2, :cond_66

    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 260
    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v3, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    if-ne v1, v3, :cond_1d

    goto :goto_66

    .line 264
    :cond_1d
    invoke-virtual {p0}, Lcom/android/server/ranging/session/BaseRangingSession;->stopNonPrivilegedBgAppTimerIfSet()V

    .line 265
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0, v2}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 269
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 270
    iget-object v2, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2}, Ljava/util/concurrent/ConcurrentMap;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    .line 271
    iget-object v4, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v4}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_61

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    if-eq p1, v3, :cond_55

    .line 272
    iget-object v6, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mStopReasonOverride:Ljava/util/concurrent/ConcurrentMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v5, v7}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_55

    :catchall_53
    move-exception p1

    goto :goto_6e

    .line 273
    :cond_55
    :goto_55
    iget-object v6, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v6, v5}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/ranging/RangingAdapter;

    invoke-interface {v5}, Lcom/android/server/ranging/RangingAdapter;->stop()V

    goto :goto_3b

    .line 275
    :cond_61
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_64
    .catchall {:try_start_1 .. :try_end_64} :catchall_53

    .line 276
    monitor-exit p0

    return v2

    .line 261
    :cond_66
    :goto_66
    :try_start_66
    const-string p1, "Ranging already stopping or stopped, skipping"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6b
    .catchall {:try_start_66 .. :try_end_6b} :catchall_53

    .line 262
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :goto_6e
    :try_start_6e
    monitor-exit p0
    :try_end_6f
    .catchall {:try_start_6e .. :try_end_6f} :catchall_53

    throw p1
.end method

.method public stopNonPrivilegedBgAppTimerIfSet()V
    .registers 3

    .line 239
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    if-eqz v0, :cond_c

    .line 240
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-virtual {v1, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    const/4 v0, 0x0

    .line 241
    iput-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    :cond_c
    return-void
.end method

.method protected declared-synchronized stopTechnologies(Ljava/util/Set;I)V
    .registers 9

    const-string v0, "Stop ranging with technologies "

    monitor-enter p0

    .line 287
    :try_start_3
    sget-object v1, Lcom/android/server/ranging/session/BaseRangingSession;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 289
    iget-object v2, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_22
    :goto_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_53

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    .line 290
    invoke-interface {v3}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    const/4 v4, 0x1

    if-eq p2, v4, :cond_47

    .line 292
    iget-object v4, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mStopReasonOverride:Ljava/util/concurrent/ConcurrentMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_47

    :catchall_45
    move-exception p1

    goto :goto_58

    .line 294
    :cond_47
    :goto_47
    iget-object v4, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mAdapters:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v4, v3}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/RangingAdapter;

    invoke-interface {v3}, Lcom/android/server/ranging/RangingAdapter;->stop()V

    goto :goto_22

    .line 297
    :cond_53
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_56
    .catchall {:try_start_3 .. :try_end_56} :catchall_45

    .line 298
    monitor-exit p0

    return-void

    :goto_58
    :try_start_58
    monitor-exit p0
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_45

    throw p1
.end method
