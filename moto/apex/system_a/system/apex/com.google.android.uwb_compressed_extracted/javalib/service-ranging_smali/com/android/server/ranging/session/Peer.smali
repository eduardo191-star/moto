.class Lcom/android/server/ranging/session/Peer;
.super Ljava/lang/Object;
.source "Peer.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mDevice:Landroid/ranging/RangingDevice;

.field private final mDeviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

.field private final mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mFusionEngine:Lcom/android/server/ranging/fusion/FusionEngine;

.field private final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mSessionHandle:Landroid/ranging/SessionHandle;

.field private final mTechnologies:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method public static synthetic $r8$lambda$0w0pxIgXaNhrSGkl35n5omerbwc(D)Z
    .registers 4

    .line 110
    const-wide/high16 v0, -0x3fec000000000000L    # -5.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$3mhhesVkeXYHF8Zn1uvLgyyBbfA(Lcom/android/server/ranging/session/Peer;Lcom/android/server/ranging/fusion/FusionEngine$Callback;Landroid/ranging/RangingData;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/Peer;->lambda$new$1(Lcom/android/server/ranging/fusion/FusionEngine$Callback;Landroid/ranging/RangingData;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BcBA7KkLMfMFjcJRyeQwrHzkHaM(Landroid/ranging/RangingData;Lcom/android/server/ranging/RangingTechnology;Lcom/android/server/ranging/session/Peer$TechnologyInfo;)V
    .registers 4

    .line 96
    invoke-virtual {p0}, Landroid/ranging/RangingData;->getRangingTechnology()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result p1

    if-ne v0, p1, :cond_d

    .line 97
    invoke-static {p2, p0}, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->-$$Nest$fputmLastData(Lcom/android/server/ranging/session/Peer$TechnologyInfo;Landroid/ranging/RangingData;)V

    .line 99
    :cond_d
    invoke-static {p2}, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->-$$Nest$fgetmStreakCounter(Lcom/android/server/ranging/session/Peer$TechnologyInfo;)Lcom/android/server/ranging/heuristic/StreakCounter;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/server/ranging/heuristic/StreakCounter;->onData(Landroid/ranging/RangingData;)V

    return-void
.end method

.method public static synthetic $r8$lambda$K_bjmf05HbIF9KAROMfDdYirv38(Lcom/android/server/ranging/session/Peer$TechnologyInfo;)V
    .registers 1

    .line 149
    invoke-static {p0}, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->-$$Nest$fgetmDisconnectEvent(Lcom/android/server/ranging/session/Peer$TechnologyInfo;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->cancel()V

    return-void
.end method

.method public static synthetic $r8$lambda$tPOVbaAmdEJ-p1zRL-24Wc_c0cM(Lcom/android/server/ranging/session/Peer;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/Peer;->lambda$setUsingTechnology$3(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 45
    const-class v0, Lcom/android/server/ranging/session/Peer;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/session/Peer;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/packets/DeviceType;Landroid/ranging/SessionHandle;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/fusion/FusionEngine$Callback;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V
    .registers 9

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lcom/android/server/ranging/session/Peer;->mDevice:Landroid/ranging/RangingDevice;

    .line 79
    iput-object p2, p0, Lcom/android/server/ranging/session/Peer;->mDeviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    .line 80
    iput-object p3, p0, Lcom/android/server/ranging/session/Peer;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 81
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/Peer;->mTechnologies:Ljava/util/concurrent/ConcurrentHashMap;

    .line 82
    iput-object p6, p0, Lcom/android/server/ranging/session/Peer;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    .line 83
    iput-object p7, p0, Lcom/android/server/ranging/session/Peer;->mExecutor:Ljava/util/concurrent/Executor;

    .line 84
    iput-object p8, p0, Lcom/android/server/ranging/session/Peer;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 86
    invoke-virtual {p4}, Landroid/ranging/SessionConfig;->getSensorFusionParams()Landroid/ranging/SensorFusionParams;

    move-result-object p1

    invoke-virtual {p1}, Landroid/ranging/SensorFusionParams;->isSensorFusionEnabled()Z

    move-result p1

    if-eqz p1, :cond_33

    .line 87
    new-instance p1, Lcom/android/server/ranging/fusion/FilteringFusionEngine;

    new-instance p2, Lcom/android/server/ranging/fusion/DataFusers$PreferentialDataFuser;

    sget-object p3, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    invoke-direct {p2, p3}, Lcom/android/server/ranging/fusion/DataFusers$PreferentialDataFuser;-><init>(Lcom/android/server/ranging/RangingTechnology;)V

    .line 89
    invoke-virtual {p4}, Landroid/ranging/SessionConfig;->isAngleOfArrivalNeeded()Z

    move-result p3

    invoke-direct {p1, p2, p3, p8}, Lcom/android/server/ranging/fusion/FilteringFusionEngine;-><init>(Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;ZLcom/android/server/ranging/RangingInjector;)V

    iput-object p1, p0, Lcom/android/server/ranging/session/Peer;->mFusionEngine:Lcom/android/server/ranging/fusion/FusionEngine;

    goto :goto_3a

    .line 91
    :cond_33
    new-instance p1, Lcom/android/server/ranging/session/Peer$NoOpFusionEngine;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/session/Peer$NoOpFusionEngine;-><init>(Lcom/android/server/ranging/session/Peer;)V

    iput-object p1, p0, Lcom/android/server/ranging/session/Peer;->mFusionEngine:Lcom/android/server/ranging/fusion/FusionEngine;

    .line 93
    :goto_3a
    iget-object p1, p0, Lcom/android/server/ranging/session/Peer;->mFusionEngine:Lcom/android/server/ranging/fusion/FusionEngine;

    new-instance p2, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0, p5}, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/ranging/session/Peer;Lcom/android/server/ranging/fusion/FusionEngine$Callback;)V

    invoke-virtual {p1, p2}, Lcom/android/server/ranging/fusion/FusionEngine;->start(Lcom/android/server/ranging/fusion/FusionEngine$Callback;)V

    return-void
.end method

.method private synthetic lambda$new$1(Lcom/android/server/ranging/fusion/FusionEngine$Callback;Landroid/ranging/RangingData;)V
    .registers 5

    .line 94
    monitor-enter p0

    .line 95
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/Peer;->mTechnologies:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda4;

    invoke-direct {v1, p2}, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda4;-><init>(Landroid/ranging/RangingData;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 101
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_10

    .line 102
    invoke-interface {p1, p2}, Lcom/android/server/ranging/fusion/FusionEngine$Callback;->onData(Landroid/ranging/RangingData;)V

    return-void

    :catchall_10
    move-exception p1

    .line 101
    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw p1
.end method

.method private synthetic lambda$setUsingTechnology$3(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 111
    invoke-interface {p1}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/Peer;->onDisconnect(Lcom/android/server/ranging/RangingTechnology;)V

    return-void
.end method

.method private declared-synchronized onDisconnect(Lcom/android/server/ranging/RangingTechnology;)V
    .registers 6

    const-string v0, " went -5 ranging intervals with no data from "

    const-string v1, "Peer "

    monitor-enter p0

    .line 137
    :try_start_5
    sget-object v2, Lcom/android/server/ranging/session/Peer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/session/Peer;->mDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iget-object v0, p0, Lcom/android/server/ranging/session/Peer;->mTechnologies:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/ranging/session/Peer$TechnologyInfo;

    invoke-static {p1}, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->-$$Nest$fgetmLastData(Lcom/android/server/ranging/session/Peer$TechnologyInfo;)Landroid/ranging/RangingData;

    move-result-object p1

    if-eqz p1, :cond_40

    .line 141
    iget-object v0, p0, Lcom/android/server/ranging/session/Peer;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {v0}, Lcom/android/server/ranging/RangingInjector;->getTelemetryManager()Lcom/android/server/ranging/telemetry/TelemetryManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/session/Peer;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 142
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/telemetry/TelemetryManager;->getLogger(Landroid/ranging/SessionHandle;)Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/session/Peer;->mDeviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    .line 143
    invoke-virtual {v0, v1, p1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->logPeerDisconnected(Lcom/android/server/ranging/oob/packets/DeviceType;Landroid/ranging/RangingData;)V
    :try_end_3d
    .catchall {:try_start_5 .. :try_end_3d} :catchall_3e

    goto :goto_40

    :catchall_3e
    move-exception p1

    goto :goto_42

    .line 145
    :cond_40
    :goto_40
    monitor-exit p0

    return-void

    :goto_42
    :try_start_42
    monitor-exit p0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_3e

    throw p1
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 149
    iget-object v0, p0, Lcom/android/server/ranging/session/Peer;->mTechnologies:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 150
    iget-object p0, p0, Lcom/android/server/ranging/session/Peer;->mFusionEngine:Lcom/android/server/ranging/fusion/FusionEngine;

    invoke-virtual {p0}, Lcom/android/server/ranging/fusion/FusionEngine;->stop()V

    return-void
.end method

.method public feedToFusionEngine(Landroid/ranging/RangingData;)V
    .registers 2

    .line 133
    iget-object p0, p0, Lcom/android/server/ranging/session/Peer;->mFusionEngine:Lcom/android/server/ranging/fusion/FusionEngine;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/fusion/FusionEngine;->feed(Landroid/ranging/RangingData;)V

    return-void
.end method

.method public declared-synchronized getActiveTechnologies()Ljava/util/Set;
    .registers 2

    monitor-enter p0

    .line 125
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/Peer;->mTechnologies:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object v0

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method public declared-synchronized setNotUsingTechnology(Lcom/android/server/ranging/RangingTechnology;)V
    .registers 3

    monitor-enter p0

    .line 120
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/Peer;->mTechnologies:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/session/Peer$TechnologyInfo;

    invoke-static {v0}, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->-$$Nest$fgetmDisconnectEvent(Lcom/android/server/ranging/session/Peer$TechnologyInfo;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->cancel()V

    .line 121
    iget-object v0, p0, Lcom/android/server/ranging/session/Peer;->mFusionEngine:Lcom/android/server/ranging/fusion/FusionEngine;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/fusion/FusionEngine;->removeDataSource(Lcom/android/server/ranging/RangingTechnology;)V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 122
    monitor-exit p0

    return-void

    :catchall_17
    move-exception p1

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1
.end method

.method public declared-synchronized setUsingTechnology(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;)V
    .registers 7

    monitor-enter p0

    .line 107
    :try_start_1
    new-instance v0, Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/session/Peer;->mExecutor:Ljava/util/concurrent/Executor;

    iget-object v2, p0, Lcom/android/server/ranging/session/Peer;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {v0, p1, v1, v2}, Lcom/android/server/ranging/heuristic/StreakCounter;-><init>(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V

    .line 109
    iget-object v1, p0, Lcom/android/server/ranging/session/Peer;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    .line 110
    invoke-virtual {v0}, Lcom/android/server/ranging/heuristic/StreakCounter;->count()Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v2

    new-instance v3, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v2, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v2

    .line 109
    invoke-virtual {v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->when(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;

    move-result-object v1

    .line 111
    new-instance v2, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/ranging/session/Peer;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;)V

    invoke-virtual {v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V

    .line 113
    iget-object v2, p0, Lcom/android/server/ranging/session/Peer;->mTechnologies:Ljava/util/concurrent/ConcurrentHashMap;

    .line 114
    invoke-interface {p1}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v3

    new-instance v4, Lcom/android/server/ranging/session/Peer$TechnologyInfo;

    invoke-direct {v4, v0, v1}, Lcom/android/server/ranging/session/Peer$TechnologyInfo;-><init>(Lcom/android/server/ranging/heuristic/StreakCounter;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    .line 113
    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    iget-object v0, p0, Lcom/android/server/ranging/session/Peer;->mFusionEngine:Lcom/android/server/ranging/fusion/FusionEngine;

    invoke-interface {p1}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/fusion/FusionEngine;->addDataSource(Lcom/android/server/ranging/RangingTechnology;)V
    :try_end_3c
    .catchall {:try_start_1 .. :try_end_3c} :catchall_3e

    .line 117
    monitor-exit p0

    return-void

    :catchall_3e
    move-exception p1

    :try_start_3f
    monitor-exit p0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw p1
.end method
