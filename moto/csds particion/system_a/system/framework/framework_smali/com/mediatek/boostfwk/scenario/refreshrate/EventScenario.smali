.class public Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;
.super Lcom/mediatek/boostfwk/scenario/BasicScenario;
.source "EventScenario.java"


# instance fields
.field private blacklist mIsMarked:Z

.field private blacklist mIsVariableRefreshRateEnabled:Z

.field private blacklist mScenarioAction:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 47
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->mIsMarked:Z

    .line 45
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->mIsVariableRefreshRateEnabled:Z

    .line 48
    const/4 v0, 0x7

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->mScenario:I

    .line 49
    return-void
.end method


# virtual methods
.method public blacklist getIsMarked()Z
    .registers 2

    .line 61
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->mIsMarked:Z

    return v0
.end method

.method public blacklist getScenarioAction()I
    .registers 2

    .line 52
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->mScenarioAction:I

    return v0
.end method

.method public blacklist getVariableRefreshRateEnabled()Z
    .registers 2

    .line 75
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->mIsVariableRefreshRateEnabled:Z

    return v0
.end method

.method public blacklist setIsMarked(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;
    .registers 2
    .param p1, "isMarked"    # Z

    .line 65
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->mIsMarked:Z

    .line 66
    return-object p0
.end method

.method public blacklist setScenarioAction(I)Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;
    .registers 2
    .param p1, "scenarioAction"    # I

    .line 56
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->mScenarioAction:I

    .line 57
    return-object p0
.end method

.method public blacklist setVariableRefreshRateEnabled(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;
    .registers 2
    .param p1, "isVariableRefreshRateEnabled"    # Z

    .line 70
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->mIsVariableRefreshRateEnabled:Z

    .line 71
    return-object p0
.end method
