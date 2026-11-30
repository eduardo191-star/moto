.class public Lcom/mediatek/boostfwk/identify/BaseIdentify;
.super Ljava/lang/Object;
.source "BaseIdentify.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "BaseIdentify"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist dispatchScenario(Lcom/mediatek/boostfwk/scenario/BasicScenario;)Z
    .registers 3
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 50
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist isMainThreadOnly()Z
    .registers 2

    .line 57
    const/4 v0, 0x1

    return v0
.end method
