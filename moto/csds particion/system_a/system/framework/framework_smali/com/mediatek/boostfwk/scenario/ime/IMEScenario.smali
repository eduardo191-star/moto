.class public Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;
.super Lcom/mediatek/boostfwk/scenario/BasicScenario;
.source "IMEScenario.java"


# instance fields
.field protected blacklist mScenarioAction:I

.field private blacklist mWindow:Landroid/view/Window;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 48
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 49
    const/4 v0, 0x5

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;->mScenario:I

    .line 51
    return-void
.end method


# virtual methods
.method public blacklist getScenarioAction()I
    .registers 2

    .line 64
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;->mScenarioAction:I

    return v0
.end method

.method public blacklist getWindowAndClear()Landroid/view/Window;
    .registers 3

    .line 68
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;->mWindow:Landroid/view/Window;

    .line 69
    .local v0, "window":Landroid/view/Window;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;->mWindow:Landroid/view/Window;

    .line 70
    return-object v0
.end method

.method public blacklist setAction(I)Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;
    .registers 2
    .param p1, "action"    # I

    .line 54
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;->mScenarioAction:I

    .line 55
    return-object p0
.end method

.method public blacklist setWindow(Landroid/view/Window;)Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;
    .registers 2
    .param p1, "window"    # Landroid/view/Window;

    .line 59
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;->mWindow:Landroid/view/Window;

    .line 60
    return-object p0
.end method
