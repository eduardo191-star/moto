.class public final Lcom/mediatek/boostfwk/BoostModuleDispatcher;
.super Ljava/lang/Object;
.source "BoostModuleDispatcher.java"


# static fields
.field private static final blacklist SCENARIO_DIENTIFY:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/mediatek/boostfwk/identify/BaseIdentify;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist TAG:Ljava/lang/String; = "BoostModuleDispatcher"

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/BoostModuleDispatcher;

.field private static blacklist sLock:Ljava/lang/Object;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 72
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->sInstance:Lcom/mediatek/boostfwk/BoostModuleDispatcher;

    .line 73
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->sLock:Ljava/lang/Object;

    .line 75
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->SCENARIO_DIENTIFY:Landroid/util/SparseArray;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    const/4 v0, 0x1

    invoke-static {}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->rigisterScenarioCallback(ILcom/mediatek/boostfwk/identify/BaseIdentify;)Z

    .line 90
    const/4 v0, 0x2

    invoke-static {}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->rigisterScenarioCallback(ILcom/mediatek/boostfwk/identify/BaseIdentify;)Z

    .line 91
    const/4 v0, 0x3

    invoke-static {}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->rigisterScenarioCallback(ILcom/mediatek/boostfwk/identify/BaseIdentify;)Z

    .line 92
    const/4 v0, 0x5

    invoke-static {}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->rigisterScenarioCallback(ILcom/mediatek/boostfwk/identify/BaseIdentify;)Z

    .line 93
    const/4 v0, 0x4

    invoke-static {}, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/message/MsgIdentify;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->rigisterScenarioCallback(ILcom/mediatek/boostfwk/identify/BaseIdentify;)Z

    .line 94
    const/4 v0, 0x6

    invoke-static {}, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->rigisterScenarioCallback(ILcom/mediatek/boostfwk/identify/BaseIdentify;)Z

    .line 95
    const/4 v0, 0x7

    invoke-static {}, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->rigisterScenarioCallback(ILcom/mediatek/boostfwk/identify/BaseIdentify;)Z

    .line 96
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/BoostModuleDispatcher;
    .registers 2

    .line 78
    sget-object v0, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->sInstance:Lcom/mediatek/boostfwk/BoostModuleDispatcher;

    if-nez v0, :cond_17

    .line 79
    sget-object v0, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 80
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->sInstance:Lcom/mediatek/boostfwk/BoostModuleDispatcher;

    if-nez v1, :cond_12

    .line 81
    new-instance v1, Lcom/mediatek/boostfwk/BoostModuleDispatcher;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->sInstance:Lcom/mediatek/boostfwk/BoostModuleDispatcher;

    .line 83
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 85
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->sInstance:Lcom/mediatek/boostfwk/BoostModuleDispatcher;

    return-object v0
.end method


# virtual methods
.method public blacklist rigisterScenarioCallback(ILcom/mediatek/boostfwk/identify/BaseIdentify;)Z
    .registers 4
    .param p1, "scenarioId"    # I
    .param p2, "baseIdentity"    # Lcom/mediatek/boostfwk/identify/BaseIdentify;

    .line 119
    if-eqz p2, :cond_9

    .line 120
    sget-object v0, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->SCENARIO_DIENTIFY:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 121
    const/4 v0, 0x1

    return v0

    .line 123
    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist scenarioActionDispatcher(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V
    .registers 6
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 99
    const-string v0, "BoostModuleDispatcher"

    if-nez p1, :cond_a

    .line 100
    const-string v1, "No scenario to dispatcher."

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    return-void

    .line 104
    :cond_a
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/BasicScenario;->getScenario()I

    move-result v1

    .line 105
    .local v1, "scenarioId":I
    sget-object v2, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->SCENARIO_DIENTIFY:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/boostfwk/identify/BaseIdentify;

    .line 106
    .local v2, "identify":Lcom/mediatek/boostfwk/identify/BaseIdentify;
    if-nez v2, :cond_1e

    .line 107
    const-string v3, "Not found identify scenario."

    invoke-static {v0, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    return-void

    .line 111
    :cond_1e
    invoke-virtual {v2}, Lcom/mediatek/boostfwk/identify/BaseIdentify;->isMainThreadOnly()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Util;->isMainThread()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 112
    return-void

    .line 115
    :cond_2b
    invoke-virtual {v2, p1}, Lcom/mediatek/boostfwk/identify/BaseIdentify;->dispatchScenario(Lcom/mediatek/boostfwk/scenario/BasicScenario;)Z

    .line 116
    return-void
.end method
