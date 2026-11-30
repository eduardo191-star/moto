.class public Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;
.super Ljava/lang/Object;
.source "UwbMakeBeforeBreakEngine.java"

# interfaces
.implements Lcom/android/server/ranging/engine/RangingEngine;


# static fields
.field private static final SWAP_THRESHOLD:Lcom/android/x/ranging/com/google/common/collect/Range;

.field private static final TAG:Ljava/lang/String; = "UwbMakeBeforeBreakEngine"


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

.field private mOkToStopAlt:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private mOkToStopUwb:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private final mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

.field private mStartAlt:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private mStartUwb:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private final mStateStateMachine:Lcom/android/server/ranging/common/StateMachine;

.field private mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;


# direct methods
.method public static synthetic $r8$lambda$-ces0LxCBdM6RnsYG487uaOtI8w(D)Z
    .registers 4

    .line 161
    const-wide/high16 v0, -0x3fe8000000000000L    # -6.0

    cmpg-double p0, p0, v0

    if-gtz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$1ZKQ4F5HDX_txWkpMbG7kb16Axo(D)Z
    .registers 4

    .line 126
    sget-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->SWAP_THRESHOLD:Lcom/android/x/ranging/com/google/common/collect/Range;

    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/Range;->upperEndpoint()Ljava/lang/Comparable;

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

.method public static synthetic $r8$lambda$4YulCo_DJTxjN63QMpIFQXa01mM(D)Z
    .registers 4

    .line 145
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$7bu27ydwcE8ANZLs8YCvSTDHAwo(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->handleFailureEvent(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BXATc0005n-snXI-yKbleYiE8No(D)Z
    .registers 4

    .line 129
    const-wide/16 v0, 0x0

    cmpg-double p0, p0, v0

    if-gez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$CDY2Akf2BGeWqxViLiHCpoW5VRI(D)Z
    .registers 4

    .line 127
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$DSdrCCUaqXQY21NZoQt_PQEbbgs(D)Z
    .registers 4

    .line 151
    const-wide/high16 v0, 0x4010000000000000L    # 4.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$FMH0xRiQvfy2qQ7Emvx2smGfZXc(D)Z
    .registers 4

    .line 138
    const-wide/16 v0, 0x0

    cmpg-double p0, p0, v0

    if-gez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$KhKRMarN_20cJQyocElXWd-PkbM(D)Z
    .registers 4

    .line 136
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$LE6MFDCyg-0Cj2m7Ts2g_8x5LoM(D)Z
    .registers 4

    .line 130
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$PgG-rm4bBMHw92XcSU_ZyAjvgbc(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->lambda$altOnly$22(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bQWFChDNksscnxXQL0lv_o0f1Fg(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->lambda$swapping$21(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$c71MlMy_G_3GcCHv3R1oxWcUdoo(D)Z
    .registers 4

    .line 163
    const-wide/high16 v0, -0x3fe8000000000000L    # -6.0

    cmpg-double p0, p0, v0

    if-gtz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$f-QRgvNio9SoJQiBtjIfM_It4gI(D)Z
    .registers 4

    .line 153
    sget-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->SWAP_THRESHOLD:Lcom/android/x/ranging/com/google/common/collect/Range;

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

.method public static synthetic $r8$lambda$f9m-MbxcmNE79ZSPdr_S1RuK0iA(D)Z
    .registers 4

    .line 148
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$fd2MtoxkNVIvTqB98c0NLCblvwY(D)Z
    .registers 4

    .line 139
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$h16t5I26KCiVfyC8rpLK0zfEctw(D)Z
    .registers 4

    .line 154
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$mQtmztA30MULpyHOyzEeOypfPhg(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->lambda$uwbOnly$20(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pEW2YYnUunt55SLpoILjHOqE4nI(D)Z
    .registers 4

    .line 133
    const-wide/high16 v0, 0x4010000000000000L    # 4.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$sICIz_s9ESST1uRmb8n5D4-6ED8(D)Z
    .registers 4

    .line 135
    sget-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->SWAP_THRESHOLD:Lcom/android/x/ranging/com/google/common/collect/Range;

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

.method public static synthetic $r8$lambda$tkfpMuswQlXIGLM95ob8YrgDUBQ(D)Z
    .registers 4

    .line 144
    sget-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->SWAP_THRESHOLD:Lcom/android/x/ranging/com/google/common/collect/Range;

    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/Range;->lowerEndpoint()Ljava/lang/Comparable;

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

.method public static synthetic $r8$lambda$u6Ta8DUBZ60xk6Qg4KvBu0olNY0(D)Z
    .registers 4

    .line 156
    const-wide/16 v0, 0x0

    cmpl-double p0, p0, v0

    if-lez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$uexXns5Uunt6xt7_8DhAQGQVKEk(D)Z
    .registers 4

    .line 147
    const-wide/16 v0, 0x0

    cmpl-double p0, p0, v0

    if-lez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$zByvryJUOmh38RedA3QXfBb7e7s(D)Z
    .registers 4

    .line 157
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 3

    const-wide/high16 v0, 0x4018000000000000L    # 6.0

    .line 51
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-wide/high16 v1, 0x4020000000000000L    # 8.0

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/Range;->closed(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/android/x/ranging/com/google/common/collect/Range;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->SWAP_THRESHOLD:Lcom/android/x/ranging/com/google/common/collect/Range;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/ranging/RangingTechnology;Lcom/android/server/ranging/engine/RangingEngine$EngineListener;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V
    .registers 7

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    .line 91
    iput-object p2, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    .line 92
    iput-object p3, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mExecutor:Ljava/util/concurrent/Executor;

    .line 93
    iput-object p4, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 94
    new-instance p1, Lcom/android/server/ranging/common/StateMachine;

    sget-object p2, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->SWAPPING:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    invoke-direct {p1, p2}, Lcom/android/server/ranging/common/StateMachine;-><init>(Ljava/lang/Enum;)V

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mStateStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 95
    new-instance p1, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    invoke-direct {p1, p3}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    .line 96
    new-instance p1, Lcom/android/server/ranging/heuristic/RawRangeMeters;

    invoke-direct {p1, p3}, Lcom/android/server/ranging/heuristic/RawRangeMeters;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    .line 97
    new-instance p1, Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    const-wide v0, 0x3fd999999999999aL    # 0.4

    invoke-direct {p1, v0, v1, p3}, Lcom/android/server/ranging/heuristic/DerivativeEstimator;-><init>(DLjava/util/concurrent/Executor;)V

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    return-void
.end method

.method private declared-synchronized altOnly()V
    .registers 4

    monitor-enter p0

    .line 205
    :try_start_1
    sget-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " only"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mStateStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->ALT_ONLY:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 208
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mStartUwb:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    iput-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 209
    new-instance v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;)V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V
    :try_end_2c
    .catchall {:try_start_1 .. :try_end_2c} :catchall_2e

    .line 216
    monitor-exit p0

    return-void

    :catchall_2e
    move-exception v0

    :try_start_2f
    monitor-exit p0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw v0
.end method

.method private declared-synchronized handleAltFailure()V
    .registers 3

    monitor-enter p0

    .line 263
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mStateStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1a

    const/4 v1, 0x2

    if-eq v0, v1, :cond_14

    goto :goto_22

    .line 269
    :cond_14
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->reset()V

    goto :goto_22

    :catchall_18
    move-exception v0

    goto :goto_24

    .line 266
    :cond_1a
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-virtual {v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->cancel()V

    .line 267
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->uwbOnly()V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_18

    .line 271
    :goto_22
    monitor-exit p0

    return-void

    :goto_24
    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_18

    throw v0
.end method

.method private declared-synchronized handleFailureEvent(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 4

    const-string v0, "Detected "

    monitor-enter p0

    .line 243
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    if-ne p1, v1, :cond_14

    .line 244
    sget-object p1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->TAG:Ljava/lang/String;

    const-string v0, "Detected UWB failure"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->handleUwbFailure()V

    goto :goto_33

    :catchall_12
    move-exception p1

    goto :goto_35

    .line 246
    :cond_14
    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    if-ne p1, v1, :cond_33

    .line 247
    sget-object p1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " failure"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->handleAltFailure()V
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_12

    .line 250
    :cond_33
    :goto_33
    monitor-exit p0

    return-void

    :goto_35
    :try_start_35
    monitor-exit p0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_12

    throw p1
.end method

.method private declared-synchronized handleUwbFailure()V
    .registers 3

    monitor-enter p0

    .line 252
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mStateStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v1, 0x1

    if-eq v0, v1, :cond_13

    goto :goto_21

    .line 255
    :cond_13
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-virtual {v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->cancel()V

    .line 256
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->altOnly()V

    goto :goto_21

    :catchall_1c
    move-exception v0

    goto :goto_23

    .line 253
    :cond_1e
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->reset()V
    :try_end_21
    .catchall {:try_start_1 .. :try_end_21} :catchall_1c

    .line 260
    :goto_21
    monitor-exit p0

    return-void

    :goto_23
    :try_start_23
    monitor-exit p0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_1c

    throw v0
.end method

.method private synthetic lambda$altOnly$22(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 210
    monitor-enter p0

    .line 211
    :try_start_1
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->startTechnologies(Ljava/util/Set;)V

    .line 212
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    new-instance v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;)V

    invoke-virtual {p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V

    .line 213
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->swapping()V

    .line 214
    monitor-exit p0

    return-void

    :catchall_1b
    move-exception p1

    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1b

    throw p1
.end method

.method private synthetic lambda$swapping$21(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 190
    monitor-enter p0

    .line 191
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mOkToStopUwb:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    if-ne p1, v0, :cond_1b

    .line 192
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-virtual {p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->cancel()V

    .line 193
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->stopTechnologies(Ljava/util/Set;)V

    .line 194
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->altOnly()V

    goto :goto_32

    :catchall_19
    move-exception p1

    goto :goto_34

    .line 195
    :cond_1b
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mOkToStopAlt:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    if-ne p1, v0, :cond_32

    .line 196
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-virtual {p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->cancel()V

    .line 197
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->stopTechnologies(Ljava/util/Set;)V

    .line 198
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->uwbOnly()V

    .line 200
    :cond_32
    :goto_32
    monitor-exit p0

    return-void

    :goto_34
    monitor-exit p0
    :try_end_35
    .catchall {:try_start_1 .. :try_end_35} :catchall_19

    throw p1
.end method

.method private synthetic lambda$uwbOnly$20(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 176
    monitor-enter p0

    .line 177
    :try_start_1
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->startTechnologies(Ljava/util/Set;)V

    .line 178
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    new-instance v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;)V

    invoke-virtual {p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V

    .line 179
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->swapping()V

    .line 180
    monitor-exit p0

    return-void

    :catchall_1b
    move-exception p1

    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1b

    throw p1
.end method

.method private declared-synchronized reset()V
    .registers 3

    monitor-enter p0

    .line 274
    :try_start_1
    sget-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->TAG:Ljava/lang/String;

    const-string v1, "All active technologies have stopped. Resetting..."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-virtual {v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->cancel()V

    .line 276
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mListener:Lcom/android/server/ranging/engine/RangingEngine$EngineListener;

    invoke-virtual {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->getTechnologiesToStart()Ljava/util/EnumSet;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/ranging/engine/RangingEngine$EngineListener;->startTechnologies(Ljava/util/Set;)V

    .line 277
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->swapping()V
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1b

    .line 278
    monitor-exit p0

    return-void

    :catchall_1b
    move-exception v0

    :try_start_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw v0
.end method

.method private declared-synchronized swapping()V
    .registers 5

    monitor-enter p0

    .line 185
    :try_start_1
    sget-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->TAG:Ljava/lang/String;

    const-string v1, "Swapping"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mStateStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->SWAPPING:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 188
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mOkToStopUwb:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    iget-object v2, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mOkToStopAlt:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    const/4 v3, 0x0

    new-array v3, v3, [Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->whenAny(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;[Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 189
    new-instance v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;)V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_28

    .line 202
    monitor-exit p0

    return-void

    :catchall_28
    move-exception v0

    :try_start_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    throw v0
.end method

.method private declared-synchronized uwbOnly()V
    .registers 3

    monitor-enter p0

    .line 171
    :try_start_1
    sget-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->TAG:Ljava/lang/String;

    const-string v1, "UWB only"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mStateStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->UWB_ONLY:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 174
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mStartAlt:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    iput-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mNextEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 175
    new-instance v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;)V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1d

    .line 182
    monitor-exit p0

    return-void

    :catchall_1d
    move-exception v0

    :try_start_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw v0
.end method


# virtual methods
.method public getTechnologiesToStart()Ljava/util/EnumSet;
    .registers 2

    .line 102
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    iget-object p0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0, p0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized onData(Landroid/ranging/RangingData;)V
    .registers 3

    monitor-enter p0

    .line 220
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter;->onData(Landroid/ranging/RangingData;)V

    .line 221
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter;->onData(Landroid/ranging/RangingData;)V

    .line 222
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/heuristic/RawRangeMeters;->onData(Landroid/ranging/RangingData;)V

    .line 223
    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/heuristic/DerivativeEstimator;->onData(Landroid/ranging/RangingData;)V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 224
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
    .registers 5

    const-string v0, "Unexpected stop of "

    monitor-enter p0

    const/16 v1, 0x9

    if-ne p2, v1, :cond_9

    .line 231
    monitor-exit p0

    return-void

    .line 233
    :cond_9
    :try_start_9
    sget-object p2, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    sget-object p2, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    if-ne p1, p2, :cond_24

    .line 236
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->handleUwbFailure()V

    goto :goto_2b

    :catchall_22
    move-exception p1

    goto :goto_2d

    .line 237
    :cond_24
    iget-object p2, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    if-ne p1, p2, :cond_2b

    .line 238
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->handleAltFailure()V
    :try_end_2b
    .catchall {:try_start_9 .. :try_end_2b} :catchall_22

    .line 240
    :cond_2b
    :goto_2b
    monitor-exit p0

    return-void

    :goto_2d
    :try_start_2d
    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_22

    throw p1
.end method

.method public declared-synchronized start(Ljava/util/Set;)V
    .registers 8

    monitor-enter p0

    .line 107
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->getTechnologiesToStart()Ljava/util/EnumSet;

    move-result-object v0

    .line 108
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    .line 109
    invoke-interface {v1}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/EnumSet;->remove(Ljava/lang/Object;)Z

    .line 110
    invoke-interface {v1}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v2

    sget-object v3, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    if-ne v2, v3, :cond_33

    .line 111
    new-instance v2, Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v3, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mExecutor:Ljava/util/concurrent/Executor;

    iget-object v4, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {v2, v1, v3, v4}, Lcom/android/server/ranging/heuristic/StreakCounter;-><init>(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V

    iput-object v2, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    goto :goto_9

    :catchall_30
    move-exception p1

    goto/16 :goto_1ee

    .line 112
    :cond_33
    invoke-interface {v1}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAlt:Lcom/android/server/ranging/RangingTechnology;

    if-ne v2, v3, :cond_47

    .line 113
    new-instance v2, Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v3, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mExecutor:Ljava/util/concurrent/Executor;

    iget-object v4, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {v2, v1, v3, v4}, Lcom/android/server/ranging/heuristic/StreakCounter;-><init>(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V

    iput-object v2, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    goto :goto_9

    .line 115
    :cond_47
    sget-object v2, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Attempted to start unexpected technology "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " ignoring..."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 119
    :cond_67
    invoke-virtual {v0}, Ljava/util/EnumSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1d7

    .line 124
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    new-instance v2, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda0;-><init>()V

    .line 126
    invoke-virtual {v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda11;-><init>()V

    .line 127
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v2, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    new-instance v3, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda13;

    invoke-direct {v3}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda13;-><init>()V

    .line 129
    invoke-virtual {v2, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v1

    new-instance v2, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda14;

    invoke-direct {v2}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda14;-><init>()V

    .line 130
    invoke-virtual {v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    .line 124
    invoke-virtual {p1, v0, v1, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->whenAll(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mStartUwb:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 131
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    .line 133
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda15;

    invoke-direct {v1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda15;-><init>()V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v3, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    new-instance v4, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda16;

    invoke-direct {v4}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda16;-><init>()V

    .line 135
    invoke-virtual {v3, v4}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v1

    new-instance v3, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda17;

    invoke-direct {v3}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda17;-><init>()V

    .line 136
    invoke-virtual {v1, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v4, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    new-instance v5, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda18;

    invoke-direct {v5}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda18;-><init>()V

    .line 138
    invoke-virtual {v4, v5}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v3

    new-instance v4, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda19;

    invoke-direct {v4}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda19;-><init>()V

    .line 139
    invoke-virtual {v3, v4}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v3

    filled-new-array {v3}, [Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v3

    .line 131
    invoke-virtual {p1, v0, v1, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->whenAll(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mOkToStopAlt:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 142
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    new-instance v3, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda20;

    invoke-direct {v3}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda20;-><init>()V

    .line 144
    invoke-virtual {v1, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda1;-><init>()V

    .line 145
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v3, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    new-instance v4, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda2;-><init>()V

    .line 147
    invoke-virtual {v3, v4}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v1

    new-instance v3, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda3;

    invoke-direct {v3}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda3;-><init>()V

    .line 148
    invoke-virtual {v1, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v1

    new-array v2, v2, [Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    .line 142
    invoke-virtual {p1, v0, v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->whenAll(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mStartAlt:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 149
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    .line 151
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v2, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    new-instance v3, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda5;-><init>()V

    .line 153
    invoke-virtual {v2, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v1

    new-instance v2, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda6;-><init>()V

    .line 154
    invoke-virtual {v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v3, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mDerivative:Lcom/android/server/ranging/heuristic/DerivativeEstimator;

    new-instance v4, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda7;

    invoke-direct {v4}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda7;-><init>()V

    .line 156
    invoke-virtual {v3, v4}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v2

    new-instance v3, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda8;

    invoke-direct {v3}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda8;-><init>()V

    .line 157
    invoke-virtual {v2, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v2

    filled-new-array {v2}, [Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v2

    .line 149
    invoke-virtual {p1, v0, v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->whenAll(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mOkToStopUwb:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 160
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    .line 161
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda9;-><init>()V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v0

    .line 160
    invoke-virtual {p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->when(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 162
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mEventFactory:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;

    iget-object v0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    iget-object v1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mRangeM:Lcom/android/server/ranging/heuristic/RawRangeMeters;

    .line 163
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/StreakCounter;->count(Lcom/android/server/ranging/heuristic/RangeHeuristic;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    move-result-object v0

    .line 162
    invoke-virtual {p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->when(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    .line 165
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mAltFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    new-instance v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;)V

    invoke-virtual {p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V

    .line 166
    iget-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->mUwbFailure:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    new-instance v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;)V

    invoke-virtual {p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V

    .line 167
    invoke-direct {p0}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->swapping()V
    :try_end_1d5
    .catchall {:try_start_1 .. :try_end_1d5} :catchall_30

    .line 168
    monitor-exit p0

    return-void

    .line 120
    :cond_1d7
    :try_start_1d7
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to start technologies: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 168
    :goto_1ee
    monitor-exit p0
    :try_end_1ef
    .catchall {:try_start_1d7 .. :try_end_1ef} :catchall_30

    throw p1
.end method
