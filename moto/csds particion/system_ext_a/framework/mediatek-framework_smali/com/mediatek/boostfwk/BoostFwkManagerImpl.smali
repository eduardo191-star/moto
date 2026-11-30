.class public final Lcom/mediatek/boostfwk/BoostFwkManagerImpl;
.super Lcom/mediatek/boostfwk/BoostFwkManager;
.source "BoostFwkManagerImpl.java"


# static fields
.field private static blacklist sBoostDispatcher:Lcom/mediatek/boostfwk/BoostModuleDispatcher;

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/BoostFwkManagerImpl;

.field private static blacklist sLock:Ljava/lang/Object;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 48
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;->sInstance:Lcom/mediatek/boostfwk/BoostFwkManagerImpl;

    .line 49
    invoke-static {}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->getInstance()Lcom/mediatek/boostfwk/BoostModuleDispatcher;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;->sBoostDispatcher:Lcom/mediatek/boostfwk/BoostModuleDispatcher;

    .line 50
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;->sLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Lcom/mediatek/boostfwk/BoostFwkManager;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/BoostFwkManagerImpl;
    .registers 2

    .line 53
    sget-object v0, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;->sInstance:Lcom/mediatek/boostfwk/BoostFwkManagerImpl;

    if-nez v0, :cond_17

    .line 54
    sget-object v0, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 55
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;->sInstance:Lcom/mediatek/boostfwk/BoostFwkManagerImpl;

    if-nez v1, :cond_12

    .line 56
    new-instance v1, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;->sInstance:Lcom/mediatek/boostfwk/BoostFwkManagerImpl;

    .line 58
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 60
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;->sInstance:Lcom/mediatek/boostfwk/BoostFwkManagerImpl;

    return-object v0
.end method


# virtual methods
.method public blacklist perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V
    .registers 3
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 66
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->disableSBE()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 67
    return-void

    .line 69
    :cond_7
    sget-object v0, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;->sBoostDispatcher:Lcom/mediatek/boostfwk/BoostModuleDispatcher;

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->scenarioActionDispatcher(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 70
    return-void
.end method

.method public varargs blacklist perfHint([Lcom/mediatek/boostfwk/scenario/BasicScenario;)V
    .registers 6
    .param p1, "scenarios"    # [Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 75
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->disableSBE()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 76
    return-void

    .line 79
    :cond_7
    array-length v0, p1

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_18

    aget-object v2, p1, v1

    .line 80
    .local v2, "basicScenario":Lcom/mediatek/boostfwk/scenario/BasicScenario;
    if-nez v2, :cond_10

    .line 81
    goto :goto_15

    .line 83
    :cond_10
    sget-object v3, Lcom/mediatek/boostfwk/BoostFwkManagerImpl;->sBoostDispatcher:Lcom/mediatek/boostfwk/BoostModuleDispatcher;

    invoke-virtual {v3, v2}, Lcom/mediatek/boostfwk/BoostModuleDispatcher;->scenarioActionDispatcher(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 79
    .end local v2    # "basicScenario":Lcom/mediatek/boostfwk/scenario/BasicScenario;
    :goto_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 85
    :cond_18
    return-void
.end method
