.class public Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;
.super Lcom/mediatek/boostfwk/scenario/BasicScenario;
.source "ViewScenario.java"


# instance fields
.field protected blacklist mPkgName:Ljava/lang/String;

.field protected blacklist mScenarioAction:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 46
    return-void
.end method

.method public constructor blacklist <init>(IILjava/lang/String;)V
    .registers 4
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "pkgName"    # Ljava/lang/String;

    .line 48
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 49
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;->mScenario:I

    .line 50
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;->mScenarioAction:I

    .line 51
    iput-object p3, p0, Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;->mPkgName:Ljava/lang/String;

    .line 52
    return-void
.end method


# virtual methods
.method public blacklist getPackageName()Ljava/lang/String;
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;->mPkgName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getScenarioAction()I
    .registers 2

    .line 55
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;->mScenarioAction:I

    return v0
.end method
