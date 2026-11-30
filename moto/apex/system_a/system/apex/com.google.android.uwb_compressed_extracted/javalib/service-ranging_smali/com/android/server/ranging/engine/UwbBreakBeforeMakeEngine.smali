.class public Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;
.super Ljava/lang/Object;
.source "UwbBreakBeforeMakeEngine.java"

# interfaces
.implements Lcom/android/server/ranging/engine/RangingEngine;


# static fields
.field private static final SWAP_THRESHOLD:Lcom/android/x/ranging/com/google/common/collect/Range;

.field private static final TAG:Ljava/lang/String; = "UwbBreakBeforeMakeEngine"


# instance fields
.field private final mAlt:Lcom/android/server/ranging/RangingTechnology;

.field private mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

.field private final mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

.field private final mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

.field private mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private mNextTechnology:Lcom/android/server/ranging/RangingTechnology;

.field private final mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

.field private mStartAltTransition:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private mStartUwbTransition:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;


# direct methods
.method public static synthetic $r8$lambda$1e1x5kHRN5mHe04_vDnuPpb7CHQ(D)Z
    .registers 4

    .line 134
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$5kPoWnutBS4pgp_69w-o4VXZfCo(D)Z
    .registers 4

    .line 128
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$E5dVwlPRv7Yab6825saBuMTxi68(Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->handleFailureEvent(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EJSNSSmUUgRaz6cbSlDvlGWsJCA(D)Z
    .registers 4

    .line 137
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$EzAeWdIaPowKricK4YwgibmLcBA(D)Z
    .registers 4

    .line 143
    const-wide/high16 v0, -0x3ff0000000000000L    # -4.0

    cmpg-double p0, p0, v0

    if-gtz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$GPTGxxaEIWkkf5bHrKc6fhhWqXY(Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->lambda$startUwb$10(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Hn9Q9Z_tf1SrViWECbR4LrKeMA0(D)Z
    .registers 4

    .line 125
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$HnTO7GDHs_8EXaw_j1gqj6yjqxc(D)Z
    .registers 4

    .line 141
    const-wide/high16 v0, -0x3ff0000000000000L    # -4.0

    cmpg-double p0, p0, v0

    if-gtz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$YpTP2kAFBmM5zmg7-49j7OoE64I(D)Z
    .registers 4

    .line 133
    sget-object v0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->SWAP_THRESHOLD:Lcom/android/x/ranging/com/google/common/collect/Range;

    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/Range;->lowerEndpoint()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    cmpg-double p0, p0, v0

    if-gtz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$dk14MDqwwv0VMauuKxTtTLGukxA(Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->lambda$startAlt$11(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kKQLX2b2W-pwrQojcC832msTCOE(D)Z
    .registers 4

    .line 124
    sget-object v0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->SWAP_THRESHOLD:Lcom/android/x/ranging/com/google/common/collect/Range;

    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/Range;->upperEndpoint()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$mCwwH08HNTypgc4WztV9cLIKJUg(D)Z
    .registers 4

    .line 136
    const-wide/16 v0, 0x0

    cmpg-double p0, p0, v0

    if-gez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$st8OMTS-UXYWtN6VWPdiqOk7V00(D)Z
    .registers 4

    .line 127
    const-wide/16 v0, 0x0

    cmpl-double p0, p0, v0

    if-lez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 3

    const-wide/high16 v0, 0x4018000000000000L    # 6.0

    .line 52
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-wide/high16 v1, 0x4020000000000000L    # 8.0

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/Range;->closed(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/android/x/ranging/com/google/common/collect/Range;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->SWAP_THRESHOLD:Lcom/android/x/ranging/com/google/common/collect/Range;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/ranging/RangingTechnology;Lcom/android/server/ranging/engine/RangingEngine$EngineListener;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V
    .registers 7

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mNextTechnology:Lcom/android/server/ranging/RangingTechnology;

    .line 84
    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    .line 85
    iput-object p2, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    .line 86
    iput-object p3, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mExecutor:Ljava/util/concurrent/Executor;

    .line 87
    iput-object p4, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 88
    new-instance p1, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    invoke-direct {p1, p3}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    .line 89
    new-instance p1, Lcom/android/server/ranging/heuristic/RawRangeMeters;

    invoke-direct {p1, p3}, Lcom/android/server/ranging/heuristic/RawRangeMeters;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    .line 90
    new-instance p1, Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    const-wide v0, 0x3fd999999999999aL    # 0.4

    invoke-direct {p1, v0, v1, p3}, Lcom/android/server/ranging/heuristic/DerivativeEstimator;-><init>(DLjava/util/concurrent/Executor;)V

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    return-void
.end method

.method private declared-synchronized handleFailureEvent(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    monitor-enter p0

    .line 203
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    if-ne p1, v0, :cond_17

    .line 204
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mNextTechnology:Lcom/android/server/ranging/RangingTechnology;

    .line 205
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->stopTechnologies(Ljava/util/Set;)V

    goto :goto_2a

    :catchall_15
    move-exception p1

    goto :goto_2c

    .line 206
    :cond_17
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    if-ne p1, v0, :cond_2a

    .line 207
    sget-object p1, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mNextTechnology:Lcom/android/server/ranging/RangingTechnology;

    .line 208
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->stopTechnologies(Ljava/util/Set;)V
    :try_end_2a
    .catchall {:try_start_1 .. :try_end_2a} :catchall_15

    .line 210
    :cond_2a
    :goto_2a
    monitor-exit p0

    return-void

    :goto_2c
    :try_start_2c
    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_15

    throw p1
.end method

.method private synthetic lambda$startAlt$11(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 172
    monitor-enter p0

    .line 173
    :try_start_1
    sget-object p1, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mNextTechnology:Lcom/android/server/ranging/RangingTechnology;

    .line 174
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->stopTechnologies(Ljava/util/Set;)V

    .line 175
    monitor-exit p0

    return-void

    :catchall_12
    move-exception p1

    monitor-exit p0
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_12

    throw p1
.end method

.method private synthetic lambda$startUwb$10(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 156
    monitor-enter p0

    .line 157
    :try_start_1
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mNextTechnology:Lcom/android/server/ranging/RangingTechnology;

    .line 158
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->stopTechnologies(Ljava/util/Set;)V

    .line 159
    monitor-exit p0

    return-void

    :catchall_12
    move-exception p1

    monitor-exit p0
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_12

    throw p1
.end method

.method private declared-synchronized startAlt()V
    .registers 4

    const-string v0, "Start "

    monitor-enter p0

    .line 164
    :try_start_3
    sget-object v1, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v1}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->startTechnologies(Ljava/util/Set;)V

    .line 167
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    new-instance v1, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;)V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V

    .line 170
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mStartUwbTransition:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    iput-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 171
    new-instance v1, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;)V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_39

    .line 178
    monitor-exit p0

    return-void

    :catchall_39
    move-exception v0

    :try_start_3a
    monitor-exit p0
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_39

    throw v0
.end method

.method private declared-synchronized startUwb()V
    .registers 3

    monitor-enter p0

    .line 149
    :try_start_1
    sget-object v0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->TAG:Ljava/lang/String;

    const-string v1, "Start UWB"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    sget-object v1, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v1}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->startTechnologies(Ljava/util/Set;)V

    .line 152
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    new-instance v1, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;)V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V

    .line 154
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mStartAltTransition:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    iput-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 155
    new-instance v1, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;)V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_2b

    .line 161
    monitor-exit p0

    return-void

    :catchall_2b
    move-exception v0

    :try_start_2c
    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw v0
.end method


# virtual methods
.method getAltFailure()Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;
    .registers 1

    .line 219
    iget-object p0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    return-object p0
.end method

.method getNextEvent()Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;
    .registers 1

    .line 214
    iget-object p0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    return-object p0
.end method

.method public getTechnologiesToStart()Ljava/util/EnumSet;
    .registers 2

    .line 95
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    iget-object p0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0, p0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0
.end method

.method getUwbFailure()Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;
    .registers 1

    .line 224
    iget-object p0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    return-object p0
.end method

.method public declared-synchronized onData(Landroid/ranging/RangingData;)V
    .registers 3

    monitor-enter p0

    .line 182
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter;->onData(Landroid/ranging/RangingData;)V

    .line 183
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter;->onData(Landroid/ranging/RangingData;)V

    .line 184
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/heuristic/RawRangeMeters;->onData(Landroid/ranging/RangingData;)V

    .line 185
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/heuristic/DerivativeEstimator;->onData(Landroid/ranging/RangingData;)V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 186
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

.method public declared-synchronized onTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;I)V
    .registers 3

    monitor-enter p0

    const/16 p1, 0x9

    if-eq p2, p1, :cond_7

    .line 191
    monitor-exit p0

    return-void

    .line 194
    :cond_7
    :try_start_7
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->cancel()V

    goto :goto_11

    :catchall_f
    move-exception p1

    goto :goto_2a

    .line 196
    :cond_11
    :goto_11
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-virtual {p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->cancel()V

    .line 197
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-virtual {p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->cancel()V

    .line 198
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mNextTechnology:Lcom/android/server/ranging/RangingTechnology;

    sget-object p2, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    if-ne p1, p2, :cond_25

    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->startUwb()V

    goto :goto_28

    .line 199
    :cond_25
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->startAlt()V
    :try_end_28
    .catchall {:try_start_7 .. :try_end_28} :catchall_f

    .line 200
    :goto_28
    monitor-exit p0

    return-void

    :goto_2a
    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_f

    throw p1
.end method

.method public declared-synchronized start(Ljava/util/Set;)V
    .registers 8

    monitor-enter p0

    .line 102
    :try_start_1
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move-object v1, v0

    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    .line 103
    invoke-interface {v2}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v3

    sget-object v4, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    if-ne v3, v4, :cond_1d

    move-object v0, v2

    goto :goto_7

    .line 105
    :cond_1d
    invoke-interface {v2}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    if-ne v3, v4, :cond_27

    move-object v1, v2

    goto :goto_7

    .line 108
    :cond_27
    sget-object v3, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Attempted to start unexpected technology "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " ignoring..."

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :catchall_47
    move-exception p1

    goto/16 :goto_131

    :cond_4a
    if-eqz v0, :cond_118

    if-eqz v1, :cond_118

    .line 118
    new-instance p1, Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v2, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mExecutor:Ljava/util/concurrent/Executor;

    iget-object v3, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {p1, v0, v2, v3}, Lcom/android/server/ranging/heuristic/StreakCounter;-><init>(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    .line 119
    new-instance p1, Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mExecutor:Ljava/util/concurrent/Executor;

    iget-object v2, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {p1, v1, v0, v2}, Lcom/android/server/ranging/heuristic/StreakCounter;-><init>(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    .line 122
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    new-instance v2, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda3;-><init>()V

    .line 124
    invoke-virtual {v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda4;-><init>()V

    .line 125
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v2, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    new-instance v3, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda5;-><init>()V

    .line 127
    invoke-virtual {v2, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v1

    new-instance v2, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda6;-><init>()V

    .line 128
    invoke-virtual {v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    .line 122
    invoke-virtual {p1, v0, v1, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->whenAll(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mStartAltTransition:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 131
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    new-instance v3, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda7;

    invoke-direct {v3}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda7;-><init>()V

    .line 133
    invoke-virtual {v1, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda8;-><init>()V

    .line 134
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v3, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    new-instance v4, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda9;

    invoke-direct {v4}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda9;-><init>()V

    .line 136
    invoke-virtual {v3, v4}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v1

    new-instance v3, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda10;

    invoke-direct {v3}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda10;-><init>()V

    .line 137
    invoke-virtual {v1, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v1

    new-array v2, v2, [Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    .line 131
    invoke-virtual {p1, v0, v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->whenAll(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mStartUwbTransition:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 140
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    .line 141
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda11;-><init>()V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v0

    .line 140
    invoke-virtual {p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->when(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 142
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    .line 143
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda12;

    invoke-direct {v1}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine$$ExternalSyntheticLambda12;-><init>()V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v0

    .line 142
    invoke-virtual {p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->when(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 145
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->startAlt()V
    :try_end_116
    .catchall {:try_start_1 .. :try_end_116} :catchall_47

    .line 146
    monitor-exit p0

    return-void

    .line 114
    :cond_118
    :try_start_118
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BreakBeforeMakeEngine requires configs for both UWB and "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_131
    monitor-exit p0
    :try_end_132
    .catchall {:try_start_118 .. :try_end_132} :catchall_47

    throw p1
.end method
