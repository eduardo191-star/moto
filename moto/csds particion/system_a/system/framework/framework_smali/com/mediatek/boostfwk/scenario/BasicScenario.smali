.class public Lcom/mediatek/boostfwk/scenario/BasicScenario;
.super Ljava/lang/Object;
.source "BasicScenario.java"


# instance fields
.field protected blacklist mScenario:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    return-void
.end method

.method public constructor blacklist <init>(I)V
    .registers 2
    .param p1, "scenario"    # I

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/BasicScenario;->mScenario:I

    .line 47
    return-void
.end method


# virtual methods
.method public blacklist getScenario()I
    .registers 2

    .line 50
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/BasicScenario;->mScenario:I

    return v0
.end method
